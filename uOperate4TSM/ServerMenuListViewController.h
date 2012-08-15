//
//  ServerListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "PullToRefreshUITableViewController.h"
#import "ServerListViewController.h"
#import "LogInViewController.h"

@class Server;

@interface ServerMenuListViewController : PullToRefreshUITableViewController<ServerListViewControllerDelegate, LogInViewControllerDelegate> {
    UIViewController<UISplitViewControllerDelegate>  *_detailsViewController;
    BOOL _dataRefreshStarted;
    BOOL _dataChanged;
}

@property (nonatomic, strong) UIBarButtonItem *editButton;
@property (nonatomic, strong) UIBarButtonItem *doneButton;
@property (nonatomic, strong) UIBarButtonItem *addButton;
@property (nonatomic, strong) UISegmentedControl *segmentedControl;

@end
