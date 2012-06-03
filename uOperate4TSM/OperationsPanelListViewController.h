//
//  ServerListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "PullToRefreshUITableViewController.h"

@class Server;

@interface OperationsPanelListViewController : PullToRefreshUITableViewController 
{
    NSMutableArray *_serverList;
}

@property (nonatomic, strong) Server *currentServer;

@end
