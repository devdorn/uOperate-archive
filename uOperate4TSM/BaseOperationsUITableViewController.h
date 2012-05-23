//
//  BaseOperationsUITableViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "RefreshableUITableViewController.h"

@class Server;
@interface BaseOperationsUITableViewController : RefreshableUITableViewController<UIActionSheetDelegate>

@property (nonatomic, strong) Server *currentServer;

@end
