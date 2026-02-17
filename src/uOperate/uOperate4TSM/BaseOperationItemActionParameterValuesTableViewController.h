//
//  BaseOperationItemActionParameterValuesTableViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 16.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseOperationItemActionParameterValuesViewController.h"
#import "BaseCell.h"

@class OperationItemActionParameterValue;

@interface BaseOperationItemActionParameterValuesTableViewController : BaseOperationItemActionParameterValuesViewController<UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, strong) NSMutableArray *selectedItems;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *sectionAwareActionParameterValues;
@property (nonatomic, getter = hasNoResults) BOOL noResults;
@property (nonatomic, getter = isLoading) BOOL loading;
@property (nonatomic, strong) NSMutableDictionary *sectionHeaders;
@property (nonatomic, strong) NSMutableDictionary *sectionFooters;

- (void)setSelectedItem:(OperationItemActionParameterValue *)selectedItem; 
- (OperationItemActionParameterValue *)selectedItem;

- (NSMutableArray *)selectedItems;
- (void)deselectCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)selectCellAtIndexPath:(NSIndexPath *)indexPath;
- (NSIndexPath *)indexPathForCurrentSelectedItem;
- (void)selectCell:(UITableViewCell *)cell;
- (void)deselectCell:(UITableViewCell *)cell;

- (BOOL)didUncheckTableViewCellForOperationItemActionParameterValue:(OperationItemActionParameterValue *)paramValue atIndexPath:(NSIndexPath *)indexPath;
- (void)setCellValueForTableViewCell:(UITableViewCell *)cell withOpertionItemActionParameterValue:(OperationItemActionParameterValue *)possibleValue forParameterType:(NSString *)parameterType;
- (void)selectTableViewCellForOperationItemActionParameterValue:(OperationItemActionParameterValue *)paramValue
                               forMaxiumSelectionCount:(NSUInteger)maximumSelectionCount
                                           atIndexPath:(NSIndexPath *)indexPath;

- (NSArray *)sourceItems;
- (NSArray *)additionalSourceItems;
- (id)sourceItemAtIndexPath:(NSIndexPath *)indexPath;

- (NSMutableArray *)operationItemActionParameterValuesForList:(NSArray *)list;

- (NSString *)titleForSectionHeader;
- (NSString *)titleForSectionFooter;
- (UITableViewCell *)handleMessageCell;

@end
