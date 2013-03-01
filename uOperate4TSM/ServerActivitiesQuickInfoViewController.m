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
#import "ServerActivityQuickInfoLogMessageListViewController.h"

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

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    self.contentSizeForViewInPopover = self.view.frame.size;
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
    self.selectedItem = activityEntry;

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

        _alertView = [[UTAlertView alloc]initWithDefaultOkCancelButtonsAndTitle:[Common localizedStringWithLocalisationPrefix:@"ServerActivityQuickInfoViewController.AlertView.CancelProcess.title"]
                                                                        message:commandString
                                                                           onOk:^
        {
            [self postCommandWithCommandString:commandString forIndexPath:indexPath];
        } onCancel:^{}];

        [_alertView show];
    } else {
        [self showParameterDialogForRequestCommandType:RequestCommandTypeCancel andIndexPath:indexPath];
    }
}

- (void)postCommandWithCommandString:(NSString *)commandString forIndexPath:(NSIndexPath *)indexPath {
    __block ServerActivityQuickInfoCell *cell = (ServerActivityQuickInfoCell *) [self.tableView cellForRowAtIndexPath:indexPath];
    [cell showActivity:YES];
    
    ActionCommand *command = [[ActionCommand alloc] initWithServerId:self.currentServer.serverId andCommandString:commandString];
    [[OperationsStore sharedStore] executeCommand:command
                                        forServer:self.currentServer
                            withRequestIdentifier:self
                                         andBlock:^(id data, NSError *error)
     {
         if (data) {
             [Common showCommandExecutionResultDialog:@[data] forUIViewController:self];
         } else {
             if (error) {
                 UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{}];
                 [alert show];
             }
         }
         [cell showActivity:NO];
         [self refreshData];
     }];
}

- (void)reply:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
    self.selectedItem = [[self sourceItems] objectAtIndex:indexPath.row];
    [self showParameterDialogForRequestCommandType:RequestCommandTypeReply andIndexPath:indexPath];
}


- (void)follow:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
    ServerActivityQuickInfoLogMessageListViewController *controller = [[ServerActivityQuickInfoLogMessageListViewController alloc]
                                                              initWithActivity:[[self sourceItems] objectAtIndex:indexPath.row]];
    
    UINavigationController *navigationController = [[UINavigationController alloc]
                                                    initWithRootViewController:controller];
    
    [navigationController setModalPresentationStyle:UIModalPresentationCurrentContext];
    
    [self presentViewController:navigationController animated:YES completion:NULL];
}

- (void)showParameterDialogForRequestCommandType:(RequestCommandType)requestCommandType andIndexPath:(NSIndexPath *)indexPath{
    ServerActivitiesRequestParameterViewController *controller = [[ServerActivitiesRequestParameterViewController alloc] initWithRequest:self.selectedItem requestCommandType:requestCommandType andIndexPath:indexPath];
    controller.delegate = self;

    UINavigationController *navigationController = [[UINavigationController alloc]
                                                    initWithRootViewController:controller];

    [navigationController setModalPresentationStyle:UIModalPresentationCurrentContext];
    
    [self presentViewController:navigationController animated:YES completion:NULL];
}

#pragma mark - ServerActivitiesRequestParameterViewControllerDelegate
- (void)commandForCurrentRequest:(NSString *)commandString atIndexPath:(NSIndexPath *)indexPath {
    if (commandString) {
        _alertView = [[UTAlertView alloc]initWithDefaultOkCancelButtonsAndTitle:[Common localizedStringWithLocalisationPrefix:@"ServerActivityQuickInfoViewController.AlertView.CancelProcess.title"]
                                                                        message:commandString
                                                                           onOk:^
                      {
                          [self postCommandWithCommandString:commandString forIndexPath:indexPath];
                      } onCancel:^{}];
        
        [_alertView show];
    }
    
    [self dismissViewControllerAnimated:YES completion:NULL];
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
    
    // litle dirty, but....
    // reply button only on requsts, follow button on non-request activities
    cell.replyButton.hidden = !(logEntry.serverActivityType == ServerActivityTypeRequest);
    cell.followButton.hidden = !cell.replyButton.hidden;
    
    return cell;
}

@end
