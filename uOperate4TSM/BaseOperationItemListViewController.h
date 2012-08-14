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
#import "SortView.h"

#define CellIdentifier @"OperationItemCell"
#define ActionsDialogTagNumber 1000

@class Server;

@interface BaseOperationItemListViewController : BaseViewController <UIActionSheetDelegate, UIPopoverControllerDelegate, UITableViewDataSource, UITableViewDelegate, OperationItemCellDelegate, OperationItemActionParametersViewControllerDelegate, SortViewDelegate> {
    
    UITableViewStyle _style;
    UIView *_headerView;
    UILabel *_lastRefreshLabel;
    UIActionSheet *_actionSheet;
}

@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) Server *currentServer;
@property (nonatomic, strong) UIBarButtonItem *refreshButton;
@property (nonatomic, strong) UIBarButtonItem *actionLogButton;
@property (nonatomic, strong) UIBarButtonItem *sortButton;
@property (nonatomic, strong) UIBarButtonItem *actionButton;
@property (nonatomic, strong) UIView *toolbarView;
@property (nonatomic, strong) UILabel *toolbarViewLabel;
@property (nonatomic, strong) UIPopoverController *infoPopover;
@property (nonatomic, strong) NSMutableArray *selectedItems;
@property (nonatomic, strong) NSMutableArray *sourceItems;
@property (nonatomic, strong) SortView *sortView;
@property (nonatomic, strong) OperationItemAction *currentOperationItemAction;
@property (nonatomic, strong) NSArray *currentActions;
@property (nonatomic, strong) NSArray *sortItems;
@property (nonatomic, getter = hasNoResults) BOOL noResults;

- (id)initWithStyle:(UITableViewStyle)style;

- (NSDate *)lastRefreshDate;
- (void)setLastRefreshDate:(NSDate *)refreshDate;

- (void)enableActionButton:(BOOL)enable;
- (void)enableRefreshButton:(BOOL)enable;
- (void)enableActionLogButton:(BOOL)enable;
- (void)enableSortButton:(BOOL)enable;
- (void)enableAllButtons:(BOOL)enable;

- (void)setToolbarMessage:(NSString *)message;
- (void)dialogOKCancelWithTitle:(NSString *)title;
- (NSArray *)operationItemActionsForSelectedOperationItems;
- (void)refreshData:(id)sender;
- (void)refreshData;
- (NSMutableArray *)fetchOperationItems;
- (void)chooseAction:(id)sender;
- (void)updateStatusBarItemStatistic;

- (void)initToolBar;
- (void)initNavigationBar;
- (void)presentPopoverControllerWithViewController:(UIViewController *)viewController sender:(id)sender;

- (void)selectCell:(UITableViewCell *)cell;
- (void)deselectCell:(UITableViewCell *)cell;
- (void)deselectCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)selectCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)selectTableViewCellForCurrentItem:(id)currentItem forMaxiumSelectionCount:(NSUInteger)maximumSelectionCount atIndexPath:(NSIndexPath *)indexPath;
- (UITableViewCell * )emptyResultCell;

@end
