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
    DriveActionSetOnline = 1
}DriveAction;

@interface DriveListViewController : BaseOperationsUITableViewController<UIPopoverControllerDelegate>
{
    NSMutableArray *_selectedDrives;
    DriveAction _currentDriveAction;
    NSMutableArray *_driveList;
    UIPopoverController *_infoPopover;
}

@end
