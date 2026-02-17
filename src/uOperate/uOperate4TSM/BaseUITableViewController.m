//
//  BaseUITableViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseUITableViewController.h"
#import "SettingsManager.h"

@implementation BaseUITableViewController

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        if (style == UITableViewStyleGrouped) {
            self.tableView.backgroundView = [[UTThemeManager sharedTheme]contentBackgroundView];
        } else {
            self.tableView.separatorColor = [[UTThemeManager sharedTheme]tableBackgroundColor];
            self.tableView.backgroundColor = [[UTThemeManager sharedTheme]tableBackgroundColor];
        }
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.clearsSelectionOnViewWillAppear = NO;
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self.tableView reloadData];
}

- (void)refreshData {
    
}

#pragma mark - TableViewHelper
- (UITableViewCell *)handleMessageCell {
    if (self.hasNoResults) {
        if (self.isLoading) {
            return [BaseUITableViewController loadingCellforTableView:self.tableView];
        } else {
            return [BaseUITableViewController emptyCellforTableView:self.tableView];
        }
    }
    return nil;
}

- (UITableViewCell *)handleLoadMoreCellWithIndexPath:(NSIndexPath *)indexPath {
    if (self.hasMoreDataOnServer
        && self.maxFilteredRecordCount > indexPath.row
        && self.sourceItems.count == indexPath.row)
    {
        return [BaseUITableViewController loadMoreCellforTableView:self.tableView];
    }
    return nil;
}

- (BOOL)handleLoadMoreActionWithIndexPath:(NSIndexPath *)indexPath {
    BOOL result = NO;
    if (self.hasMoreDataOnServer
        && self.sourceItems.count == indexPath.row) {
        self.currentPageIndex += 1;
        self.loadMore = YES;
        [self refreshData];
        result = YES;
    }
    return result;
}

- (NSMutableArray *)selectedItems {
    if (!_selectedItems) {
        _selectedItems = [[NSMutableArray alloc] init];
    }
    return _selectedItems;
}

- (void)setSelectedItem:(id)selectedItem {
    [[self selectedItems] removeAllObjects];

    if (selectedItem) {
        [[self selectedItems] addObject:selectedItem];
    }
}

- (id)selectedItem {
    if (![self selectedItems] || [[self selectedItems] count] == 0) {
        return nil;
    }
    return [[self selectedItems] objectAtIndex:0];
}

- (void)selectCell:(UITableViewCell *)cell {
    if ([cell respondsToSelector:@selector(setSelectedStyle:)]) {
        [cell performSelector:@selector(setSelectedStyle:) withObject:@"YES"];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    }
}

- (void)deselectCell:(UITableViewCell *)cell {
    if ([cell respondsToSelector:@selector(setSelectedStyle:)]) {
        [cell performSelector:@selector(setSelectedStyle:) withObject:@"NO"];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
    }
}

- (void)deselectCellAtIndexPath:(NSIndexPath *)indexPath { 
    [self deselectCell:[[self tableView] cellForRowAtIndexPath:indexPath]];
    [self setSelectedItem:nil];
}

- (void)selectCellAtIndexPath:(NSIndexPath *)indexPath {
    NSIndexPath *oldPath = [NSIndexPath indexPathForRow:
                            [[self sourceItems] indexOfObject:[self selectedItem]] 
                                              inSection:indexPath.section];
    
    [self deselectCellAtIndexPath:oldPath];
    
    [self selectCell:[[self tableView] cellForRowAtIndexPath:indexPath]];
    [self setSelectedItem:[self.sourceItems objectAtIndex:indexPath.row]];
}

- (void)selectTableViewCellForCurrentItem:(id)currentItem 
                  forMaxiumSelectionCount:(NSUInteger)maximumSelectionCount atIndexPath:(NSIndexPath *)indexPath{
    
    // uncheck handling
    if ([[self selectedItems] indexOfObject:currentItem] != NSNotFound) {
        [[self selectedItems] removeObject:currentItem];
        [self deselectCell:[self.tableView cellForRowAtIndexPath:indexPath]];
        [self.tableView deselectRowAtIndexPath:indexPath animated:NO];
        return;
    }
    
    if (maximumSelectionCount <= self.selectedItems.count) {
        if (maximumSelectionCount == 1) {
            // deselect the other cell and select this one
            [self selectCellAtIndexPath:indexPath];
        } 
        [self.tableView deselectRowAtIndexPath:indexPath animated:NO];
        return;
    }
    
    UITableViewCell *cell = [self.tableView cellForRowAtIndexPath:indexPath];
    [self selectCell:cell];
    [[self selectedItems] addObject:currentItem];
    [self.tableView deselectRowAtIndexPath:indexPath animated:NO];
}

- (BOOL)shouldReloadFilteredDataFromServer {
    return (self.hasMoreDataOnServer || self.currentPageIndex > 0);
}

- (BOOL)hasMoreDataOnServer {
    return (self.maxRecordCount > self.sourceItems.count);
}

- (NSUInteger)nextPageIndex {
    return (self.hasMoreDataOnServer) ? self.currentPageIndex +1 : self.currentPageIndex;
}

- (RequestFilter *)requestFilter {
    if (!_requestFilter) {
        _requestFilter = [[RequestFilter alloc]init];
    }

    _requestFilter.pageIndex = self.currentPageIndex;
    _requestFilter.pageSize = [[SettingsManager sharedManager] maxRecordsPerPage];
    return _requestFilter;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NSInteger count = self.sourceItems.count;
    
    if (count == 0) {
        // we need one row for cell for the "Empty message"
        self.noResults = YES;
        self.tableView.allowsSelection = NO;
        count = 1;
    } else {
        self.noResults = NO;
        self.tableView.allowsSelection = YES;
        if (self.hasMoreDataOnServer && self.maxFilteredRecordCount > self.sourceItems.count) {
            // we need on more row for "loadMore cell"
            count += 1;
        }
    }
    return count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    return [BaseUITableViewController emptyCellforTableView:self.tableView];
}

- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    if (self.showAlternateCellColoring) {
        UIColor *backGroundColor;
        
        // no background changes for "selected" cells
        // unfortunately the "selected" property has a different meaning in iOS, so we had to workarround this :(
        if (cell.tag == 815) {
            backGroundColor = [[UTThemeManager sharedTheme] selectedCellBackgroundColor];
        } else if (indexPath.row % 2 == 0) {
            backGroundColor = [[UTThemeManager sharedTheme] alternateBackgroundColorForOperationItemCell];
        } else {
            backGroundColor = [[UTThemeManager sharedTheme] backgroundColorForOperationItemCell];
        }
        
        cell.backgroundColor = backGroundColor;
    }
}

+ (BaseCell *)loadMoreCellforTableView:(UITableView *)tableView {
    return [BaseUITableViewController tableView:tableView messageCellWithText:[Common localizedStringWithLocalisationPrefix:@"MessageCell.LoadMore"]];
}

+ (BaseCell *)loadingCellforTableView:(UITableView *)tableView {
    return [BaseUITableViewController tableView:tableView messageCellWithText:[Common localizedStringWithLocalisationPrefix:@"MessageCell.Loading"]];
}

+ (BaseCell *)emptyCellforTableView:(UITableView *)tableView {
    return [BaseUITableViewController tableView:tableView messageCellWithText:[Common localizedStringWithLocalisationPrefix:@"MessageCell.NothingFound"]];
}

+ (BaseCell *)tableView:(UITableView *)tableView messageCellWithText:(NSString *)text {
    static NSString *identifier = @"MessageCell";
    BaseCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[BaseCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
        cell.textLabel.textAlignment = UITextAlignmentCenter;
        cell.textLabel.font = [[UTThemeManager sharedTheme]fontOfSize:17.0f];
        cell.textLabel.textColor = [[UTThemeManager sharedTheme]cellLabelTextColor];
    }

    cell.textLabel.text = text;
    return cell;
}


#pragma -
// iOS6
- (NSUInteger)supportedInterfaceOrientations {
    return UIInterfaceOrientationMaskAll;
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
//    if (Common.isIPad) {
//        return YES;
//    }
//    return interfaceOrientation == UIInterfaceOrientationPortrait;
    return YES;
}

@end
