//
//  ServerListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "PullToRefreshUITableViewController.h"
#import "TsmServerListViewController.h"
#import "AuthenticationViewController.h"

@class TsmServer;

@interface TsmServerMenuListViewController : PullToRefreshUITableViewController<ServerListViewControllerDelegate>
@property (nonatomic, strong) UIBarButtonItem *editButton;
@property (nonatomic, strong) UIBarButtonItem *doneButton;
@property (nonatomic, strong) UIBarButtonItem *addButton;
@property (nonatomic, strong) UISegmentedControl *segmentedControl;

@end
