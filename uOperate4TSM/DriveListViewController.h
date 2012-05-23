//
//  DriveListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseOperationsUITableViewController.h"

typedef enum{
    DriveActionNone = -1,
    DriveActionSetOffline = 0,
    DriveActionSetOnline = 1,
    DriveActionSort = 2
}DriveAction;

@interface DriveListViewController : BaseOperationsUITableViewController <UIAlertViewDelegate>
{
    NSMutableArray *_selectedDrives;
    UIBarButtonItem *_actionButton;
    DriveAction _currentDriveAction;
}

@end
