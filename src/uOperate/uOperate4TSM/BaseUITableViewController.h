//
//  BaseUITableViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseCell.h"

@interface BaseUITableViewController : UITableViewController

@property (nonatomic, strong) NSMutableArray *sourceItems;
@property (nonatomic, strong) NSMutableArray *selectedItems;
@property (nonatomic) BOOL showAlternateCellColoring;
@property (nonatomic, getter = hasNoResults) BOOL noResults;
@property (nonatomic, getter = isLoading) BOOL loading;
@property (nonatomic, strong) RequestFilter *requestFilter;
@property (nonatomic) NSUInteger maxRecordCount;
@property (nonatomic) NSUInteger maxFilteredRecordCount;
@property (nonatomic) NSUInteger currentPageIndex;
@property (nonatomic, readonly) NSUInteger nextPageIndex;
@property (nonatomic, readonly, getter = shouldReloadFilteredDataFromServer) BOOL reloadFilteredDataFromServer;
@property (nonatomic, readonly, getter = hasMoreDataOnServer) BOOL moreDataOnServer;
@property (nonatomic, getter = isLoadMore) BOOL loadMore;

+ (BaseCell *)loadingCellforTableView:(UITableView *)tableView;
+ (BaseCell *)emptyCellforTableView:(UITableView *)tableView;
+ (BaseCell *)tableView:(UITableView *)tableView messageCellWithText:(NSString *)text;
+ (BaseCell *)loadMoreCellforTableView:(UITableView *)tableView;

- (void)refreshData;
- (UITableViewCell *)handleMessageCell;
- (UITableViewCell *)handleLoadMoreCellWithIndexPath:(NSIndexPath *)indexPath;
- (BOOL)handleLoadMoreActionWithIndexPath:(NSIndexPath *)indexPath;
- (void)setSelectedItem:(id)selectedItem;
- (id)selectedItem;

- (void)selectCell:(UITableViewCell *)cell;
- (void)deselectCell:(UITableViewCell *)cell;
- (void)deselectCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)selectCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)selectTableViewCellForCurrentItem:(id)currentItem forMaxiumSelectionCount:(NSUInteger)maximumSelectionCount atIndexPath:(NSIndexPath *)indexPath;
@end
