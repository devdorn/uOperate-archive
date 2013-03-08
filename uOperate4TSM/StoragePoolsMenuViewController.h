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

@interface StoragePoolsMenuViewController : BaseUITableViewController

@property (nonatomic, strong) TsmServer *currentServer;

@end
