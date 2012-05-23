//
//  ServerListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUITableViewController.h"
#import "RefreshableUITableViewController.h"

@class MenuListViewController;

@interface ServerListViewController : RefreshableUITableViewController 
{
    
    NSMutableArray *_serverList;
    NSDate *_lastUpdate;  
}

@end
