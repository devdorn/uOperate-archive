//
//  MenuListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUITableViewController.h"

@class OperationsMenu;

@interface OperationsMenuListViewController : BaseUITableViewController<UISplitViewControllerDelegate>

@property (nonatomic, strong) OperationsMenu *operationsMenu;

- (id)initWithOperationsMenu:(OperationsMenu *)operationsMenu andStyle:(UITableViewStyle)style;

@end
