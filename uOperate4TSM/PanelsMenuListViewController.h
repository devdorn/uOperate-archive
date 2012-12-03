//
//  PanelsMenuListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 12.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseUITableViewController.h"

@class TsmServer;

@interface PanelsMenuListViewController : BaseUITableViewController {
    NSMutableArray *_panelNames;
}

@property (nonatomic, strong) TsmServer *currentServer;

- (id)initWithServer:(TsmServer *)server andStyle:(UITableViewStyle)style;

@end
