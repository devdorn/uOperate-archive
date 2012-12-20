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

- (id)initWithTitle:(NSString *)title currentServer:(TsmServer *)server currentSelectedItems:(NSArray *)currentSelectedItems andOperationItemActionsForSelectedOperationItems:(NSArray *)operationItemActionsForSelectedOperationItems {
    self = [super init];
    if (self) {
        _backupTitle = title;
        self.title = [Common localizedStringWithLocalisationPrefix:@"ActionsTableViewController.Loading"];
        self.accessibilityLabel = @"Choose Action";
        self.currentServer = server;
        self.currentSelectedItems = currentSelectedItems;
        self.operationItemActionsForSelectedOperationItems = operationItemActionsForSelectedOperationItems;
        [self refreshData];
    }
    return self;
}

- (void)refreshData {
    [[OperationsStore sharedStore]loadCapabilityIdentifiersForServer:self.currentServer andOperationItems:self.currentSelectedItems withRequestIdentifier:self andBlock:^(id data, NSError *error) {
        self.title = _backupTitle;
        if (!error) {
            self.buttonTextList = [OperationItemAction
                                   actionTitlesForSelectedItem:self.currentSelectedItems andPossibleActions:self.operationItemActionsForSelectedOperationItems andCapabilityList:data];
            [self.tableView reloadData];
            [self resizeView];
        } else {
            if (self.onError) {
                self.onError(self, error);
            }
        }
    }];
}

- (void)viewDidDisappear:(BOOL)animated{
    [super viewDidDisappear:animated];
    // since we are a popUp with no "close"
    [[OperationsStore sharedStore] cancelRequestWithRequestIdentifier:self];
}

@end
