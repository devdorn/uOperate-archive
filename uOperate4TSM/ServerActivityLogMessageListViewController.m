//
//  ServerActivitiesRequestParameterViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ServerActivityLogMessageListViewController.h"
#import "OperationsStore.h"
#import "Session.h"
#import "SVProgressHUD.h"
#import "ServerActivityLogMessage.h"

@interface ServerActivityLogMessageListViewController (){
    BOOL _frameHackProcessed;
}
@end

@implementation ServerActivityLogMessageListViewController

- (id)initWithActivity:(ServerActivity *)activity {
    self = [super initWithStyle:UITableViewStyleGrouped];
    if (self) {
        self.title = @"Messages";
        
        self.currentActivity = activity;
        
        self.requestFilter.filter = [[NSDictionary alloc]
                                     initWithObjectsAndKeys:activity.activityId,@"id",
                                     activity.serverActivityType,@"type",
                                     activity.startDate,@"startDate" ,nil];
        
        self.doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone
                                                                        target:self
                                                                        action:@selector(done:)];
        
        [[self navigationItem] setRightBarButtonItems:[NSArray arrayWithObjects:self.doneButton, nil]
                                             animated:YES];

        [self refreshData];

    }
    return self;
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
    [self.parentViewController dismissModalViewControllerAnimated:YES];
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
            self.sourceItems = data;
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
    
    BaseCell *cell;
    
    static NSString *cellIdentifier = @"activityLogCell";

    cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier];
    if (!cell) {
        cell = [[BaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:cellIdentifier];
    }
    ServerActivityLogMessage *message = [self.sourceItems objectAtIndex:indexPath.row];
    
    cell.detailTextLabel.text = message.messageId;
    cell.textLabel.text = message.message;
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [self.tableView deselectRowAtIndexPath:indexPath animated:NO];
}


@end
