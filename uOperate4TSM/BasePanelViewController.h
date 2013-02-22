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

@interface BasePanelViewController : BaseUITableViewController<UISplitViewControllerDelegate>

@property (nonatomic, strong) TsmServer *currentServer;

- (id)initWithServer:(TsmServer *)server andStyle:(UITableViewStyle)style;

@end

