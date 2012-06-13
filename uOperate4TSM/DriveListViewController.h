//
//  DriveListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseOperationsViewController.h"
#import "SortView.h"
#import "ActionPropertiesViewControllerDelegate.h"

typedef enum{
    DriveActionNone = -1,
    DriveActionSetOffline = 0,
    DriveActionSetOnline = 1
}DriveAction;

@interface DriveListViewController : BaseOperationsViewController<UITableViewDataSource, UITableViewDelegate, SortViewDelegate,ActionPropertiesViewControllerDelegate>
{
    NSMutableArray *_selectedDrives;
    DriveAction _currentDriveAction;
    NSMutableArray *_driveList;
    UIPopoverController *_infoPopover;
    UITableViewStyle _style;
    
    UIBarButtonItem *_sortBarButton;
    SortView *_sortView;
    NSArray *_sortItems;
}

@property (nonatomic, strong) UITableView *tableView;

// TEMP!
@property (nonatomic, strong) Server *currentServer;
@property (nonatomic, strong) UIBarButtonItem *refreshButton;
@property (nonatomic, strong) UIBarButtonItem *actionButton;


@end
