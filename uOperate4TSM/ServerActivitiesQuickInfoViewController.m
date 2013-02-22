//
//  ServerActivityQuickInfoViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ServerActivitiesQuickInfoViewController.h"
#import "ServerActivityQuickInfoCell.h"
#import "ServerActivity.h"
#import "OperationsStore.h"
#import "UIView+Size.h"
#import "SettingsStoreUserDefaults.h"
#import "ActionCommand.h"

#define kLastQuickInfoPanelIndex @"LastQuickPanelIndex"

@interface ServerActivitiesQuickInfoViewController() {
    UTAlertView *_alertView;
    UISegmentedControl *_segmentedControl;
    NSMutableArray *_unfilteredData;
}
@end

@implementation ServerActivitiesQuickInfoViewController

- (id)initWithServer:(TsmServer *)server andFrame:(CGRect)frame {
    self = [self initWithStyle:UITableViewStylePlain];
    if (self) {
        self.currentServer = server;
        self.view.frame = frame;
        [self refreshData];
    }
    return self;
}

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        // iPhones need "done" Button
        if (!Common.isIPad) {
            UIBarButtonItem *doneItem = [[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(done:)];
            doneItem.accessibilityLabel = @"Done";
            [[self navigationItem] setLeftBarButtonItem:doneItem];
        }
        self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        self.tableView.rowHeight = ServerActivityQuickInfoCell.rowHeight;
        self.showAlternateCellColoring = YES;
    }
    return self;
}


- (void)viewDidLoad {
    [super viewDidLoad];
    
    // Load the NIB files
    UINib *nib = [UINib nibWithNibName:ServerActivityQuickInfoCell.nibName bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:ServerActivityQuickInfoCell.cellIdentifier];
    
    [self initSegmentedControl];
}

- (void)refreshData {
    self.loading = YES;
    [[OperationsStore sharedStore] loadServerActivitiesForServer:self.currentServer
                                           withRequestIdentifier:self
                                                        andBlock:^(id data, NSError *error)
    {
        self.loading = NO;
        if (!error) {
            _unfilteredData = data;
            // already filtered!
            self.sourceItems = [self filterdDataForServerActivityType:[_segmentedControl selectedSegmentIndex]];
            [self.tableView reloadData];
        } else {
            _alertView = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{}];
            [_alertView show];
        }
    }];
}

- (void)viewDidDisappear:(BOOL)animated{
    [super viewDidDisappear:animated];
    if (_alertView) {
        [_alertView hide];
    }
    // since we are a popUp with no "close"
    [[OperationsStore sharedStore] cancelRequestWithRequestIdentifier:self];
}

- (void)done:(id)sender {
    [[self presentingViewController]dismissViewControllerAnimated:YES                                                       
                                                       completion:NULL];
}

- (void)initSegmentedControl {
    _segmentedControl = [[UISegmentedControl alloc]
                         initWithItems:[NSArray arrayWithObjects:
                                        [Common localizedString:@"Sessions" withLocalisationPrefix:@"TsmServerMenuListViewController"],
                                        [Common localizedString:@"Processes" withLocalisationPrefix:@"TsmServerMenuListViewController"],
                                        [Common localizedString:@"Requests" withLocalisationPrefix:@"TsmServerMenuListViewController"]
                                        , nil]];
    [_segmentedControl setSegmentedControlStyle:UISegmentedControlStyleBar];
    [_segmentedControl addTarget:self
                          action:@selector(showPanel:)
                forControlEvents:UIControlEventValueChanged];
    
    NSInteger lastPanelIndex = [[SettingsStoreUserDefaults sharedStore] integerForKey:kLastQuickInfoPanelIndex];
    if (lastPanelIndex) {
        [_segmentedControl setSelectedSegmentIndex:lastPanelIndex];
    } else {
        [_segmentedControl setSelectedSegmentIndex:0];
    }
    
    [[self navigationItem] setTitleView:_segmentedControl];

}

- (void)showPanel:(id)sender {
    NSUInteger idx = [_segmentedControl selectedSegmentIndex];
    [[SettingsStoreUserDefaults sharedStore] setInteger:idx forKey:kLastQuickInfoPanelIndex];
    [[SettingsStoreUserDefaults sharedStore] synchronize];
    self.sourceItems = [self filterdDataForServerActivityType:idx];
    [self.tableView reloadData];
}

- (NSMutableArray *)filterdDataForServerActivityType:(ServerActivityType)type {
    // filter data
    return [[Common filterArray:_unfilteredData
                        withKey:@"serverActivityType"
                       hasValue: [NSNumber numberWithInt:type]] mutableCopy];
}

#pragma mark - ServerActivityQuickInfoCellDelegate

- (NSIndexPath *)indexPathForCell:(UITableViewCell *)cell {
    return [[self tableView] indexPathForCell:cell];
}

- (void)cancel:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
    ServerActivity *activityEntry = [[self sourceItems] objectAtIndex:indexPath.row];

    NSString *activityTypeText;
    if (activityEntry.serverActivityType == ServerActivityTypeSession) {
        activityTypeText = @"session";        
    } else if (activityEntry.serverActivityType == ServerActivityTypeProcess) {
        activityTypeText = @"PRocess";
    } else {
        activityTypeText = @"REQuest";        
    }

    if (activityEntry.serverActivityType != ServerActivityTypeRequest) {
        __block NSString *commandString = [NSString stringWithFormat:@"CANcel %@ %@", activityTypeText, activityEntry.activityId];
        ActionCommand *command = [[ActionCommand alloc] initWithServerId:self.currentServer.serverId andCommandString:commandString];

        _alertView = [[UTAlertView alloc]initWithDefaultOkCancelButtonsAndTitle:[Common localizedStringWithLocalisationPrefix:@"ServerActivityQuickInfoViewController.AlertView.CancelProcess.title"]
                                                                        message:commandString
                                                                           onOk:^
        {
           ServerActivityQuickInfoCell *cell = (ServerActivityQuickInfoCell *) [self.tableView cellForRowAtIndexPath:indexPath];
           [cell showActivity:YES];
           
            [[OperationsStore sharedStore] executeCommand:command forServer:self.currentServer withRequestIdentifier:self andBlock:^(id data, NSError *error)
            {
                if (data) {
                    [Common showCommandExecutionResultDialog:@[data]];
                } else {
                    if (error) {
                        UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{}];
                        [alert show];
                    }
                }
                [cell showActivity:NO];
                [self refreshData];
            }];
        } onCancel:^{}];

        [_alertView show];
    } else {
        // TODO: for request open new controller for optional parameters!
    }
}

- (void)reply:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
    ServerActivity *logEntry = [[self sourceItems] objectAtIndex:indexPath.row];
    // TODO: open new controller for additional parameters!
    
////    XLog(@"reply process for entry: %@", logEntry.processItemTitle);
//    
//    _alertView = [[UTAlertView alloc]initWithDefaultOkCancelButtonsAndTitle:[Common localizedStringWithLocalisationPrefix:@"ServerActivityQuickInfoViewController.AlertView.ReplyProcess.title"]
//                                                                            message:logEntry.title
//                                                                               onOk:^
//    {
//       ServerActivityQuickInfoCell *cell = (ServerActivityQuickInfoCell *) [self.tableView cellForRowAtIndexPath:indexPath];
//       [cell showActivity:YES];
//       
//        // TODO!
//       [cell showActivity:NO];
//    
//    } onCancel:^{}];
//    
//    [_alertView show];
    
}

#pragma mark - TableViewDelegate
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *messageCell = [self handleMessageCell];
    if (messageCell) {
        return messageCell;
    }
    
    ServerActivityQuickInfoCell *cell = [tableView dequeueReusableCellWithIdentifier:ServerActivityQuickInfoCell.cellIdentifier];
    cell.delegate = self;
    
    ServerActivity *logEntry = [[self sourceItems] objectAtIndex:indexPath.row];
    cell.accessibilityLabel = logEntry.activityId;
    
    cell.headlineLabel.text = [NSString stringWithFormat:@"%@, %@", logEntry.activityId, logEntry.title];
    cell.contentTextView.text = logEntry.activityDescription;
    
    if (logEntry.serverActivityType == ServerActivityTypeProcess
        || logEntry.serverActivityType == ServerActivityTypeSession) {
            cell.replyButton.hidden = YES;
    }
    
    return cell;
}

@end
