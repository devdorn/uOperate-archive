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

@interface DriveListViewController : BaseOperationsViewController<SortViewDelegate>
{
    NSMutableArray *_selectedItems;
    DriveAction _currentDriveAction;
    NSMutableArray *_sourceItems;
    UITableViewStyle _style;
    
    UIBarButtonItem *_sortBarButton;
    SortView *_sortView;
    NSArray *_sortItems;
}

@end
