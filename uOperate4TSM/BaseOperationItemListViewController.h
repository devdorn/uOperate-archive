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
#import "BaseOperationItem.h"
#import "OperationItemCell.h"
#import "SortView.h"
#import "ListFilterListViewController.h"
#import "BaseCell.h"
#import "TsmServer.h"
#import "RequestFilter.h"
#import "SettingsManager.h"
#import "ListFilterProperty.h"
#import "OperationsStore.h"
#import "SVProgressHUD.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameterGroup.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameterComplexValue.h"
#import "User.h"
#import "Session.h"

#define ActionsDialogTagNumber 1000


@interface BaseOperationItemListViewController : BaseViewController <UIActionSheetDelegate, UITableViewDataSource, UITableViewDelegate, OperationItemCellDelegate, OperationItemActionParametersViewControllerDelegate, SortViewDelegate, ListFilterListViewControllerDelegate, UIPopoverControllerDelegate>

@property (nonatomic, strong) Class sourceItemClass;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) TsmServer *currentServer;
@property (nonatomic, strong) UIBarButtonItem *refreshButton;
//@property (nonatomic, strong) UIBarButtonItem *actionLogButton;
@property (nonatomic, strong) UIBarButtonItem *sortButton;
@property (nonatomic, strong) UIBarButtonItem *filterButton;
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
@property (nonatomic, strong) NSArray *filterItems;
@property (nonatomic, getter = hasNoResults) BOOL noResults;
@property (nonatomic, getter = isLoading) BOOL loading;
@property (nonatomic, getter = isLoadMore) BOOL loadMore;
@property (nonatomic, strong) BaseOperationItem *parentOperationItem;
@property (nonatomic, strong) RequestFilter *requestFilter;
@property (nonatomic, strong) RequestFilter *requestFilterForReload;
@property (nonatomic) NSUInteger maxRecordCount;
@property (nonatomic) NSUInteger maxFilteredRecordCount;
@property (nonatomic) NSUInteger currentPageIndex;
@property (nonatomic, readonly) NSUInteger nextPageIndex;

@property (nonatomic) SortDirection currentSortDirection;
@property (nonatomic) NSInteger currenSortItemIndex;

@property (nonatomic, readonly, getter = shouldReloadFilteredDataFromServer) BOOL reloadFilteredDataFromServer;
@property (nonatomic, readonly, getter = hasMoreDataOnServer) BOOL moreDataOnServer;
@property (nonatomic, copy) NSString *keyPrefixForSavedSortParameters;
@property (nonatomic, copy) NSString *keyPrefixForSavedFilterParameters;
@property (nonatomic, copy) NSString *filterSummary;
@property (nonatomic) BOOL reloadCurrentRecordCount;
@property (nonatomic) BOOL shouldClosePopoverOnInterfaceRotation;

- (id)initWithStyle:(UITableViewStyle)style;

- (NSDate *)lastRefreshDate;
- (void)setLastRefreshDate:(NSDate *)refreshDate;

- (void)handleFilterButtonDisplay;
- (void)saveListFilterPropertiesAsUserDefault;
- (void)refreshListFilterPropertyValuesFromUserDefault;

- (BaseOperationItem *)operationItemForRowAtIndexPath:(NSIndexPath *)indexPath;

- (void)enableActionButton:(BOOL)enable;
- (void)enableRefreshButton:(BOOL)enable;
//- (void)enableActionLogButton:(BOOL)enable;
- (void)enableSortButton:(BOOL)enable;
- (void)enableAllButtons:(BOOL)enable;

- (void)postCommandForPropertyDialogWithParametersViewController: (OperationItemActionParametersViewController *) actionParametersViewController andBlock:(void (^)(id data, NSError *error))block;
- (void)postCommandWithMessage:(NSString *)message parametersViewController: (OperationItemActionParametersViewController *) actionParametersViewController andBlock:(void (^)(id data, NSError *error))block;
- (void)postCommands:(NSArray *)commands withBlock:(void (^)(id data, NSError * error))block;

- (void)setToolbarMessage:(NSString *)message;
- (NSArray *)operationItemActionsForSelectedOperationItems;
- (void)refreshData:(id)sender;
- (void)refreshData;
- (void)refreshSelectedData;
- (void)fetchOperationItemsWithBlock:(void (^)(id data))block;

- (UITableViewCell *)handleMessageCell;
- (UITableViewCell *)handleLoadMoreCellWithIndexPath:(NSIndexPath *)indexPath;
- (BOOL)handleLoadMoreActionWithIndexPath:(NSIndexPath *)indexPath; 

- (void)updateStatusBarItemStatistic;

- (void)initToolBar;
- (void)initNavigationBar;
- (void)initSortView;

- (void)presentPopoverControllerWithViewController:(UIViewController *)viewController sender:(id)sender;
- (NSError *)errorForWrongDataSourceKey:(NSString *)dataSourceKey;

- (NSInteger)maximumSelectionCount;
- (void)deselectCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)selectCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)selectTableViewCellForCurrentItem:(id)currentItem forMaxiumSelectionCount:(NSUInteger)maximumSelectionCount atIndexPath:(NSIndexPath *)indexPath;
- (void)deselectAllCells:(id)sender;
- (void)selectAllCells:(id)sender;
- (void)selectCell:(UITableViewCell *)cell;
- (void)deselectCell:(UITableViewCell *)cell;

@end
