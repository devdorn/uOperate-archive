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
#import "BaseCell.h"
#import "TsmServer.h"
#import "RequestFilter.h"
#import "SettingsManager.h"
#import "ListFilterProperty.h"

#define ActionsDialogTagNumber 1000


@interface BaseOperationItemListViewController : BaseViewController <UIActionSheetDelegate, UITableViewDataSource, UITableViewDelegate, OperationItemCellDelegate, OperationItemActionParametersViewControllerDelegate, SortViewDelegate, UIPopoverControllerDelegate>

@property (nonatomic, strong) Class sourceItemClass;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) TsmServer *currentServer;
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
@property (nonatomic, getter = isLoading) BOOL loading;
@property (nonatomic, strong) OperationItem *parentOperationItem;
@property (nonatomic, strong) RequestFilter *requestFilter;

- (id)initWithStyle:(UITableViewStyle)style;
//- (id)initWithParentOperationItem:(OperationItem *)parentOperationItem;

- (NSDate *)lastRefreshDate;
- (void)setLastRefreshDate:(NSDate *)refreshDate;

- (void)enableActionButton:(BOOL)enable;
- (void)enableRefreshButton:(BOOL)enable;
- (void)enableActionLogButton:(BOOL)enable;
- (void)enableSortButton:(BOOL)enable;
- (void)enableAllButtons:(BOOL)enable;

- (void)postCommandForPropertyDialogWithBlock:(void (^)(NSError * error))block;

- (void)setToolbarMessage:(NSString *)message;
- (NSArray *)operationItemActionsForSelectedOperationItems;
- (void)refreshData:(id)sender;
- (void)refreshData;
- (void)fetchOperationItemsWithBlock:(void (^)(id data))block;

- (UITableViewCell *)handleMessageCell;

- (void)updateStatusBarItemStatistic;

- (void)initToolBar;
- (void)initNavigationBar;
- (void)presentPopoverControllerWithViewController:(UIViewController *)viewController sender:(id)sender;
- (NSError *)errorForWrongDataSourceKey:(NSString *)dataSourceKey;

- (void)deselectCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)selectCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)selectTableViewCellForCurrentItem:(id)currentItem forMaxiumSelectionCount:(NSUInteger)maximumSelectionCount atIndexPath:(NSIndexPath *)indexPath;

@end
