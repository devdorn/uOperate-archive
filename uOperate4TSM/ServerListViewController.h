//
//  ServerListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 31.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseUITableViewController.h"

@interface ServerListViewController : BaseUITableViewController {
   NSMutableArray *_previousSelectedServer;
}

@property (nonatomic, strong) UIBarButtonItem *cancelButton;
@property (nonatomic, strong) UIBarButtonItem *doneButton;

- (id)initWithSelectedServers:(NSMutableArray *)selectedServers andStyle:(UITableViewCellStyle)style;

@end
