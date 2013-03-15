//
//  BasePanelViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseUITableViewController.h"
#import "TsmServer.h"

@interface BasePanelTableViewController : BaseUITableViewController<UISplitViewControllerDelegate, UIPopoverControllerDelegate>

@property (nonatomic, strong) TsmServer *currentServer;
@property (nonatomic, strong) UIBarButtonItem *actionLogButton;
@property (nonatomic, strong) UIPopoverController *infoPopover;

- (id)initWithServer:(TsmServer *)server andStyle:(UITableViewStyle)style;

@end

