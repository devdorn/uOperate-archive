//
//  BaseUITableViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseUITableViewController.h"

@implementation BaseUITableViewController
@synthesize sourceItems = _sourceItems;
@synthesize selectedItems = _selectedItems;

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        self.tableView.backgroundView = [[UTThemeManager sharedTheme]contentBackgroundView];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.clearsSelectionOnViewWillAppear = NO;
}

- (void)viewDidUnload {
    [super viewDidUnload];
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}

- (void)viewWillAppear:(BOOL)animated {
    [self.tableView reloadData];
}

#pragma mark - TableViewHelper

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
    if ([cell isMemberOfClass:[UITableViewCell class]]) {
        [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
        [[cell textLabel] setTextColor:[[UTThemeManager sharedTheme]selectedCellLabelTextColor]];
    } else {
        // the cell implements some styl logic
        cell.selected = YES;
    }
}

- (void)deselectCell:(UITableViewCell *)cell {
    if ([cell isMemberOfClass:[UITableViewCell class]]) {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [[cell textLabel] setTextColor:[[UTThemeManager sharedTheme]cellLabelTextColor]];
    } else {
        // the cell implements some styl logic
        cell.selected = NO;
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
    if ([[self selectedItems] indexOfObject:currentItem] <= self.selectedItems.count) {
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

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    if (Common.isIPad) {
        return YES;
    }
    return interfaceOrientation == UIInterfaceOrientationPortrait;    
}
@end
