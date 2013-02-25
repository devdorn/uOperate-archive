//
//  ServerActivitiesRequestParameterViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUITableViewController.h"
#import "ServerActivity.h"

@interface ServerActivityQuickInfoLogMessageListViewController : BaseUITableViewController

@property (nonatomic, strong)  ServerActivity *currentActivity;
@property (nonatomic, strong)  UIBarButtonItem *doneButton;

- (id)initWithActivity:(ServerActivity *)request;

@end
