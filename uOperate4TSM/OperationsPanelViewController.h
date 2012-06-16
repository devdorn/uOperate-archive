//
//  ServerListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUITableViewController.h"

@class OperationsMenu;
@class Server; 

@interface OperationsPanelViewController : BaseUITableViewController<UISplitViewControllerDelegate>

@property (nonatomic, strong) Server *currentServer;
@property (nonatomic, strong) OperationsMenu *operationsMenu;

- (id)initWithOperationsMenu:(OperationsMenu *)operationsMenu andStyle:(UITableViewStyle)style;

@end
