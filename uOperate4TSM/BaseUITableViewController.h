//
//  BaseUITableViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface BaseUITableViewController : UITableViewController

@property (nonatomic, strong) NSMutableArray *sourceItems;
@property (nonatomic, strong) NSMutableArray *selectedItems;
@property (nonatomic) BOOL showAlternateCellColoring;

- (void)setSelectedItem:(id)selectedItem;
- (id)selectedItem;

- (void)selectCell:(UITableViewCell *)cell;
- (void)deselectCell:(UITableViewCell *)cell;
- (void)deselectCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)selectCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)selectTableViewCellForCurrentItem:(id)currentItem forMaxiumSelectionCount:(NSUInteger)maximumSelectionCount atIndexPath:(NSIndexPath *)indexPath;
@end
