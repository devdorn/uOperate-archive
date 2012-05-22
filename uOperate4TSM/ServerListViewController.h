//
//  ServerListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class MenuListViewController;

@interface ServerListViewController : UITableViewController
{
    NSMutableArray *_serverList;
    NSDate *_lastUpdate;
}

@end
