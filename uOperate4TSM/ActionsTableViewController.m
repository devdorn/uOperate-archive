//
//  ActionsTableViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 28.11.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ActionsTableViewController.h"
#import "OperationsStore.h"
#import "OperationItemAction.h"

@interface ActionsTableViewController () {
    NSString *_backupTitle;
}
@end

@implementation ActionsTableViewController

- (id)initWithTitle:(NSString *)title currentServer:(Server *)server currentSelectedItems:(NSArray *)currentSelectedItems andOperationItemActionsForSelectedOperationItems:(NSArray *)operationItemActionsForSelectedOperationItems {
    self = [super init];
    if (self) {
        _backupTitle = title;
        self.title = [Common localizedStringWithLocalisationPrefix:@"ActionsTableViewController.Loading"];

        self.currentServer = server;
        self.currentSelectedItems = currentSelectedItems;
        self.operationItemActionsForSelectedOperationItems = operationItemActionsForSelectedOperationItems;
        [self refreshData];
    }
    return self;
}

-(void)refreshData {
    // load capabilities from server
        [[OperationsStore sharedStore]loadCapabilityIdentifiersForServer:self.currentServer andOperationItems:self.currentSelectedItems withRequestIdentifier:self andBlock:^(id data, NSError *error) {
        self.title = _backupTitle;
        if (!error) {
            self.buttonTextList = [OperationItemAction
                                   actionTitlesForSelectedItem:self.currentSelectedItems andPossibleActions:self.operationItemActionsForSelectedOperationItems andCapabilityList:data];
            [self.tableView reloadData];
            [self resizeView];
        } else {
            UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{}];
            // saidly, we cannot do anything here (like clos), because we are in a UIPopUpController which has no dissmiss (?)
            [alert show];
        }
    }];
}

@end
