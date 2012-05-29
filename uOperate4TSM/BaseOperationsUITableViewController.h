//
//  BaseOperationsUITableViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUITableViewController.h"

@class Server;
@interface BaseOperationsUITableViewController : BaseUITableViewController<UIActionSheetDelegate>

@property (nonatomic, strong) Server *currentServer;
@property (nonatomic, strong) UIBarButtonItem *refreshButton;
@property (nonatomic, strong) UIBarButtonItem *actionButton;

/*to override*/
- (void)refreshData:(id)sender;
- (void)chooseAction:(id)sender;

@end
