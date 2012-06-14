//
//  ServerListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "PullToRefreshUITableViewController.h"

@class Server;

@interface ServerListViewController : PullToRefreshUITableViewController<UISplitViewControllerDelegate, UITabBarControllerDelegate>
{
    NSMutableArray *_serverList;
    UINavigationController *_detailsNavigationController;
    UIViewController *_selectedViewController;
    __strong UISegmentedControl *_segmentedControl;
}

@property (nonatomic, strong) Server *currentServer;

@end
