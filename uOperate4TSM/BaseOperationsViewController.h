//
//  BaseOperationsUITableViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUIViewController.h"

@class Server;
@interface BaseOperationsViewController : BaseUIViewController <UIActionSheetDelegate,UIPopoverControllerDelegate>

@property (nonatomic, strong) Server *currentServer;
@property (nonatomic, strong) UIBarButtonItem *refreshButton;
@property (nonatomic, strong) UIBarButtonItem *actionButton;
@property (nonatomic, strong) UIView *toolbarCenterView;
@property (nonatomic, strong) UILabel *toolbarCenterViewLabel;


- (void)setToolbarMessage:(NSString *)message;

/*to override*/
- (void)refreshData:(id)sender;
- (void)chooseAction:(id)sender;

@end
