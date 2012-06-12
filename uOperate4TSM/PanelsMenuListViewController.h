//
//  PanelsMenuListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 12.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseUITableViewController.h"

@class Server;

@interface PanelsMenuListViewController : BaseUITableViewController {
    NSMutableArray *_panelNames;
}

@property (nonatomic, strong) Server *currentServer;

- (id)initWithServer:(Server *)server andStyle:(UITableViewStyle)style;

@end
