//
//  ActionsTableViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 28.11.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ButtonTableViewController.h"
@class TsmServer;

@interface ActionsTableViewController : ButtonTableViewController

@property (nonatomic, strong) TsmServer *currentServer;
@property (nonatomic, strong) NSArray *currentSelectedItems;
@property (nonatomic, strong) NSArray *operationItemActionsForSelectedOperationItems;

- (id)initWithTitle:(NSString *)title currentServer:(TsmServer *)server currentSelectedItems:(NSArray *)currentSelectedItems andOperationItemActionsForSelectedOperationItems:(NSArray *)operationItemActionsForSelectedOperationItems;

@end
