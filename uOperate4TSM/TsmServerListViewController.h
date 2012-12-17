//
//  ServerListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 31.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseUITableViewController.h"
#import "OperationItemCell.h"

@class TsmServerListViewController;

@protocol ServerListViewControllerDelegate <NSObject>
- (void)serverlistViewController:(TsmServerListViewController *)serverListViewController changedServerSelection:(BOOL)changed;
@end

@interface TsmServerListViewController : BaseUITableViewController <OperationItemCellDelegate>

@property (nonatomic, strong) UIBarButtonItem *cancelButton;
@property (nonatomic, strong) UIBarButtonItem *doneButton;
@property (nonatomic, weak) id <ServerListViewControllerDelegate>delegate;

- (id)initWithSelectedServers:(NSMutableArray *)selectedServers andStyle:(UITableViewCellStyle)style;

@end
