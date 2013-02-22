//
//  OperationsQuickInfoViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationsQuickInfoViewController.h"
#import "OperationsQuickInfoCell.h"
#import "OperationsQuickInfoEntry.h"
#import "OperationsStore.h"
#import "UIView+Size.h"
#import "SettingsStoreUserDefaults.h"

#define kLastQuickInfoPanelIndex @"LastQuickPanelIndex"

@interface OperationsQuickInfoViewController() {
    UTAlertView *_alertView;
    UISegmentedControl *_segmentedControl;
    NSMutableArray *_unfilteredData;
}
@end

@implementation OperationsQuickInfoViewController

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
        self.tableView.rowHeight = OperationsQuickInfoCell.rowHeight;
        self.showAlternateCellColoring = YES;
    }
    return self;
}


- (void)viewDidLoad {
    [super viewDidLoad];
    
    // Load the NIB files
    UINib *nib = [UINib nibWithNibName:OperationsQuickInfoCell.nibName bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:OperationsQuickInfoCell.cellIdentifier];
    
    [self initSegmentedControl];
}

- (void)refreshData {
    self.loading = YES;
    [[OperationsStore sharedStore] loadQuickInfoForServer:self.currentServer
                                           withRequestIdentifier:self
                                                        andBlock:^(id data, NSError *error)
    {
        self.loading = NO;
        if (!error) {
            _unfilteredData = data;
            // already filtered!
            self.sourceItems = [self filterdDataForQuickInfoType:[_segmentedControl selectedSegmentIndex]];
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

    // filter data
    self.sourceItems = [self filterdDataForQuickInfoType:idx];
    [self.tableView reloadData];
}

- (NSMutableArray *)filterdDataForQuickInfoType:(QuickInfoType)type {
    // filter data
    return [[Common filterArray:_unfilteredData
                        withKey:@"quickInfoType"
                       hasValue: [NSNumber numberWithInt:type]] mutableCopy];
}

#pragma mark - OperationsQuickInfoCellDelegate

- (NSIndexPath *)indexPathForCell:(UITableViewCell *)cell {
    return [[self tableView] indexPathForCell:cell];
}

- (void)cancelProcess:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
    OperationsQuickInfoEntry *logEntry = [[self sourceItems] objectAtIndex:indexPath.row];
//    XLog(@"cancel process for entry: %@", logEntry.processItemTitle);
    
    _alertView = [[UTAlertView alloc]initWithDefaultOkCancelButtonsAndTitle:[Common localizedStringWithLocalisationPrefix:@"OperationsQuickInfoViewController.AlertView.CancelProcess.title"]
                                                                            message:logEntry.processItemTitle
       onOk:^{
           OperationsQuickInfoCell *cell = (OperationsQuickInfoCell *) [self.tableView cellForRowAtIndexPath:indexPath];
           [cell showActivity:YES];
           
           [[OperationsStore sharedStore]cancelProcessForServer:self.currentServer
                                                   andProcessId:logEntry.processId
                                          withRequestIdentifier:self
                                                       andBlock:^(id data, NSError *error) {
              [cell showActivity:NO];
              
              if (error) {
                  _alertView = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{}];
                  [_alertView show];
              } else {
                  [self refreshData];
              }
          }];
       } onCancel:^{}];
    
    [_alertView show];
}

- (void)replyProcess:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
    OperationsQuickInfoEntry *logEntry = [[self sourceItems] objectAtIndex:indexPath.row];
//    XLog(@"reply process for entry: %@", logEntry.processItemTitle);
    
    _alertView = [[UTAlertView alloc]initWithDefaultOkCancelButtonsAndTitle:[Common localizedStringWithLocalisationPrefix:@"OperationsQuickInfoViewController.AlertView.ReplyProcess.title"]
                                                                            message:logEntry.processItemTitle
                                                                               onOk:^{
       OperationsQuickInfoCell *cell = (OperationsQuickInfoCell *) [self.tableView cellForRowAtIndexPath:indexPath];
       [cell showActivity:YES];
       
       [[OperationsStore sharedStore]replyProcessForServer:self.currentServer
                                               andProcessId:logEntry.processId
                                      withRequestIdentifier:self
                                                   andBlock:^(id data, NSError *error) {
           [cell showActivity:NO];
           
           if (error) {
               _alertView = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{}];
               [_alertView show];
           } else {
               [self refreshData];
           }
       }];
    
    } onCancel:^{}];
    
    [_alertView show];
}

#pragma mark - TableViewDelegate
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *messageCell = [self handleMessageCell];
    if (messageCell) {
        return messageCell;
    }
    
    OperationsQuickInfoCell *cell = [tableView dequeueReusableCellWithIdentifier:OperationsQuickInfoCell.cellIdentifier];
    cell.delegate = self;
    
    OperationsQuickInfoEntry *logEntry = [[self sourceItems] objectAtIndex:indexPath.row];
    cell.accessibilityLabel = logEntry.processId;
    
    cell.headlineLabel.text = [NSString stringWithFormat:@"%@, %@", logEntry.processItemTitle, logEntry.processDescription];
    cell.contentTextView.text = logEntry.processStatusText;
    
//    UIImage *statusImage = [[UTThemeManager sharedTheme]statusImageForStatus:logEntry.processStatus];
//    [cell.statusImageView setImage:statusImage];
    cell.cancelButton.hidden = NO;
    cell.replyButton.hidden = NO;
    
    switch (logEntry.processStatus) {
        case ProcessStatusRunning: {
            cell.replyButton.hidden = YES;
            break;
        }
        case ProcessStatusWaiting: {
            cell.replyButton.hidden = NO;
            break;
        }
        case ProcessStatusCompletedError: {
            cell.replyButton.hidden = YES;
            cell.cancelButton.hidden = YES;
            break;
        }
    }
    
    return cell;
}

@end
