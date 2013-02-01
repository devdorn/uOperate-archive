//
//  OperationItemActionsLog.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionsLogViewController.h"
#import "OperationItemActionsLogCell.h"
#import "OperationItemActionLogEntry.h"
#import "OperationsStore.h"
#import "UIView+Size.h"

@interface OperationItemActionsLogViewController() {
    BOOL _isItemMode;
    UTAlertView *_alertView;
}
@end

@implementation OperationItemActionsLogViewController

- (id)initWithServer:(TsmServer *)server andOperationItem:(OperationItem *)operationItem andFrame:(CGRect)frame {
    self = [self initWithStyle:UITableViewStylePlain];
    if (self) {
        self.currentServer = server;
        _isItemMode = YES;
        self.currentOperationItem = operationItem;
        self.view.frame = frame;
        [self refreshData];
    }
    return self;
}

- (id)initWithServer:(TsmServer *)server andOperationItemType:(OperationItemType)operationItemType andFrame:(CGRect)frame {
    self = [self initWithStyle:UITableViewStylePlain];
    if (self) {
        self.currentServer = server;
        _isItemMode = NO;
        self.currentOperationItemType = operationItemType;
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
        self.tableView.rowHeight = OperationItemActionsLogCell.rowHeight;
        self.showAlternateCellColoring = YES;
    }
    return self;
}


- (void)viewDidLoad {
    [super viewDidLoad];
    
    // Load the NIB files
    UINib *nib = [UINib nibWithNibName:OperationItemActionsLogCell.nibName bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:OperationItemActionsLogCell.cellIdentifier];
}

- (void)refreshData {
    if (_isItemMode) {
        [self refreshDataForItem];
    } else {
        [self refreshDataForItemType];
    }
}

- (void)viewDidDisappear:(BOOL)animated{
    [super viewDidDisappear:animated];
    if (_alertView) {
        [_alertView hide];
    }
    // since we are a popUp with no "close"
    [[OperationsStore sharedStore] cancelRequestWithRequestIdentifier:self];
}

- (void)refreshDataForItem {
    self.loading = YES;
    [[OperationsStore sharedStore] loadCurrentProcessesForServer:self.currentServer
                                                andOperationItem:self.currentOperationItem
                                                  withRequestIdentifier:self andBlock:^(id data, NSUInteger maxRecordCount,  NSError *error) {
        self.loading = NO;
        if (!error) {
            self.sourceItems = data;
            [self.tableView reloadData];
        } else {
            _alertView = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{
            }];
            [_alertView show];
        }
    }];
}

- (void)refreshDataForItemType {
    self.loading = YES;
    [[OperationsStore sharedStore] loadCurrentProcessesForServer:self.currentServer
                                            andOperationItemType:self.currentOperationItemType
                                           withRequestIdentifier:self
                                                        andBlock:^(id data, NSUInteger maxRecordCount,  NSError *error) {
        self.loading = NO;        
        if (!error) {
            self.sourceItems = data;
            [self.tableView reloadData];
        } else {
            _alertView = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{}];
            [_alertView show];
        }
    }];
}

- (void)done:(id)sender {
    [[self presentingViewController]dismissViewControllerAnimated:YES                                                       
                                                       completion:NULL];
}

#pragma mark - OperationItemActionsLogCellDelegate

- (NSIndexPath *)indexPathForCell:(UITableViewCell *)cell {
    return [[self tableView] indexPathForCell:cell];
}

- (void)cancelProcess:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionLogEntry *logEntry = [[self sourceItems] objectAtIndex:indexPath.row];
//    XLog(@"cancel process for entry: %@", logEntry.processItemTitle);
    
    _alertView = [[UTAlertView alloc]initWithDefaultOkCancelButtonsAndTitle:[Common localizedStringWithLocalisationPrefix:@"OperationItemActionsLogViewController.AlertView.CancelProcess.title"]
                                                                            message:logEntry.processItemTitle
       onOk:^{
           OperationItemActionsLogCell *cell = (OperationItemActionsLogCell *) [self.tableView cellForRowAtIndexPath:indexPath];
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
    OperationItemActionLogEntry *logEntry = [[self sourceItems] objectAtIndex:indexPath.row];
//    XLog(@"reply process for entry: %@", logEntry.processItemTitle);
    
    _alertView = [[UTAlertView alloc]initWithDefaultOkCancelButtonsAndTitle:[Common localizedStringWithLocalisationPrefix:@"OperationItemActionsLogViewController.AlertView.ReplyProcess.title"]
                                                                            message:logEntry.processItemTitle
                                                                               onOk:^{
       OperationItemActionsLogCell *cell = (OperationItemActionsLogCell *) [self.tableView cellForRowAtIndexPath:indexPath];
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
    
    OperationItemActionsLogCell *cell = [tableView dequeueReusableCellWithIdentifier:OperationItemActionsLogCell.cellIdentifier];
    cell.delegate = self;
    
    OperationItemActionLogEntry *logEntry = [[self sourceItems] objectAtIndex:indexPath.row];
    cell.accessibilityLabel = logEntry.processId;
    
    cell.headlineLabel.text = [NSString stringWithFormat:@"%@, %@", logEntry.processItemTitle, logEntry.processDescription];
    cell.contentTextView.text = logEntry.processStatusText;
    
    UIImage *statusImage = [[UTThemeManager sharedTheme]statusImageForStatus:logEntry.processStatus];
    [cell.statusImageView setImage:statusImage];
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
