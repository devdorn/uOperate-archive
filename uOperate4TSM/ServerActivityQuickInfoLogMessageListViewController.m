//
//  ServerActivitiesRequestParameterViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ServerActivityQuickInfoLogMessageListViewController.h"
#import "OperationsStore.h"
#import "Session.h"
#import "SVProgressHUD.h"
#import "ServerActivityLogMessage.h"
#import "ServerActivityLogMessageQuickInfoCell.h"

@interface ServerActivityQuickInfoLogMessageListViewController (){
    BOOL _frameHackProcessed;
}
@end

@implementation ServerActivityQuickInfoLogMessageListViewController

- (id)initWithActivity:(ServerActivity *)activity {
    self = [super initWithStyle:UITableViewStylePlain];
    if (self) {
        self.title = [NSString stringWithFormat:@"%@ %@", [Common localizedStringWithLocalisationPrefix:@"ServerActivityQuickInfoLogMessageListViewController.title"], activity.activityId];

        self.currentActivity = activity;
        self.requestFilter.filter = [[NSMutableDictionary alloc]
                                     initWithObjectsAndKeys:
                                     activity.activityId, @"activityId",
                                     [NSNumber numberWithInt:activity.serverActivityType], @"serverActivityType",
                                     activity.startDate, @"startDate",nil];
        
        self.doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone
                                                                        target:self
                                                                        action:@selector(done:)];
        
        [[self navigationItem] setRightBarButtonItems:[NSArray arrayWithObjects:self.doneButton, nil]
                                             animated:YES];
        
        self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        self.tableView.rowHeight = ServerActivityLogMessageQuickInfoCell.rowHeight;
        self.showAlternateCellColoring = YES;

        [self refreshData];

    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // Load the NIB files
    UINib *nib = [UINib nibWithNibName:ServerActivityLogMessageQuickInfoCell.nibName bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:ServerActivityLogMessageQuickInfoCell.cellIdentifier];
}

- (void)viewWillLayoutSubviews {
    if (!_frameHackProcessed) {
        _frameHackProcessed = YES;
        if (Common.isIPad) {
            // Hack: no idea, why the view ist always resizing in popOver!
            if (self.presentingViewController) {
                self.view.frame = self.presentingViewController.view.frame;
            }
            
        }
        self.contentSizeForViewInPopover = self.view.frame.size;
    }
    
    [super viewWillLayoutSubviews];
}


- (void)done:(id)sender {
    [self.parentViewController dismissViewControllerAnimated:YES completion:NULL];
}

- (void)refreshData {
    if (self.isLoading) {
        return;
    }
    self.loading = YES;
    
    [[OperationsStore sharedStore] loadServerActivitiyLogMessagesForServer:[Session sharedSession].currentServer
                                                              withRequestFilter:self.requestFilter
                                                     withRequestIdentifier:self
                                                                  andBlock:^(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error)
    {
        if (!error) {
            self.maxRecordCount = maxRecordCount;
            self.maxFilteredRecordCount = maxRecordCount;
            self.loading = NO;
            if (self.isLoadMore) {
                // add"
                self.sourceItems = [[self.sourceItems arrayByAddingObjectsFromArray:data] mutableCopy];
                self.loadMore = NO;
            } else {
                self.sourceItems = data;
            }
            [self.tableView reloadData];
        } else {
          [SVProgressHUD dismiss];
          self.maxRecordCount = 0;
          self.sourceItems = 0;
          UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{}];
          [alert show];
        }
    }];
}


#pragma TableView

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *messageCell = [self handleMessageCell];
    if (messageCell) {
        return messageCell;
    }
    
    UITableViewCell *loadMoreCell = [self handleLoadMoreCellWithIndexPath:indexPath];
    if (loadMoreCell) {
        return loadMoreCell;
    }
    
    ServerActivityLogMessage *message = [self.sourceItems objectAtIndex:indexPath.row];
    
    ServerActivityLogMessageQuickInfoCell *cell = [tableView dequeueReusableCellWithIdentifier:ServerActivityLogMessageQuickInfoCell.cellIdentifier];
    
    cell.accessibilityLabel = message.messageId;
    
    cell.headlineLabel.text = [NSString stringWithFormat:@"%@ - %@", message.startDate, message.messageId];
    cell.contentTextView.text = message.message;
    [cell showIndicatorForServerity:message.severity];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if ([self handleLoadMoreActionWithIndexPath:indexPath]) {
        return;
    }

}

@end
