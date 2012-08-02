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

@interface ServerMenuListViewController : PullToRefreshUITableViewController {
    UIViewController<UISplitViewControllerDelegate>  *_detailsViewController;
    UISegmentedControl *_segmentedControl;
    BOOL _dataRefreshStarted;
}

@property (nonatomic, strong) UIBarButtonItem *editButton;
@property (nonatomic, strong) UIBarButtonItem *doneButton;

@end
