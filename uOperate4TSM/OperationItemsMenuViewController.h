//
//  StoragePoolsMenuViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "TsmServer.h"
#import "BaseUITableViewController.h"
#import "SVProgressHUD.h"
#import "OperationsStore.h"
#import "OperationsMenuCell.h"

@interface OperationItemsMenuViewController : BaseUITableViewController

@property (nonatomic, strong) Class sourceItemClass;
@property (nonatomic, strong) TsmServer *currentServer;

@end
