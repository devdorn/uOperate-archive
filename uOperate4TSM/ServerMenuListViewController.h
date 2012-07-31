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

@interface ServerMenuListViewController : PullToRefreshUITableViewController<UITabBarControllerDelegate> {
    NSMutableArray *_serverList;
    UIViewController<UISplitViewControllerDelegate>  *_detailsViewController;
    UISegmentedControl *_segmentedControl;
}

@property (nonatomic, strong) Server *currentServer;

@end
