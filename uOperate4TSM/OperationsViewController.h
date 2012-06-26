//
//  BaseOperationsUITableViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseViewController.h"
#import "OperationItemActionParametersViewController.h"
#import "OperationItem.h"
#import "OperationItemCell.h"

#define CellIdentifier @"OperationItemCell"
#define ActionsDialogTagNumber 1000

@class Server;

@interface OperationsViewController : BaseViewController <UIActionSheetDelegate, UIPopoverControllerDelegate, UITableViewDataSource, UITableViewDelegate, OperationItemCellDelegate, OperationItemActionParametersViewControllerDelegate>

@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) Server *currentServer;
@property (nonatomic, strong) UIBarButtonItem *refreshButton;
@property (nonatomic, strong) UIBarButtonItem *actionButton;
@property (nonatomic, strong) UIView *toolbarView;
@property (nonatomic, strong) UILabel *toolbarViewLabel;
@property (nonatomic, strong) UIPopoverController *infoPopover;
@property (nonatomic, strong) NSMutableArray *selectedItems;
@property (nonatomic, strong) NSMutableArray *sourceItems;

- (void)enableActionButton:(BOOL)enable;
- (void)setToolbarMessage:(NSString *)message;
- (void)dialogOKCancelWithTitle:(NSString *)title;
- (OperationItem *)operationsViewController:(UIViewController *)viewController 
             operationItemForRowAtIndexPath:(NSIndexPath *)indexPath;
- (NSArray *)operationItemActionsForSelectedOperationItems;
- (void)refreshData:(id)sender;
- (void)chooseAction:(id)sender;

@end
