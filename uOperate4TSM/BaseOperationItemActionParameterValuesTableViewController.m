//
//  BaseOperationItemActionParameterValuesTableViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 16.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationItemActionParameterValuesTableViewController.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameterComplexValue.h"
#import "BaseUOperateModel.h"
#import "BaseUITableViewController.h"

@implementation BaseOperationItemActionParameterValuesTableViewController

- (NSMutableArray *)operationItemActionParameterValuesForList:(NSArray *)list {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    
    for (BaseUOperateModel *item in list) {
        OperationItemActionParameterValue *value = [[OperationItemActionParameterValue alloc] initWithType:self.operationItemActionParameter.type content:[item title] andOperationItemActionParameter:self.operationItemActionParameter];
        
        [result addObject:value];
    }
    return result;
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    self.sectionAwareActionParameterValues = nil;
    [self.tableView reloadData];

    // register for keyboard notifications
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(resizeViewForKeyboard:)
                                                 name:UIKeyboardWillShowNotification
                                               object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(resizeViewForKeyboard:)
                                                 name:UIKeyboardWillHideNotification
                                               object:nil];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [[self navigationController] setToolbarHidden:YES animated:YES];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    
    // unregister  notifications while not visible.
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


#pragma mark - Keyboard Notification methods

- (void)resizeViewForKeyboard:(NSNotification *)notification {
    [Common resizeScrollView:self.contentView onController:self forKeyboardNotification:notification];
}

- (void)loadView {
    [super loadView];
    
    self.tableView = [[UITableView alloc] initWithFrame:self.contentView.frame style:UITableViewStyleGrouped];
    self.tableView.autoresizingMask = (UIViewAutoresizingFlexibleHeight | UIViewAutoresizingFlexibleWidth);
    
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    // we have our own background in the baseclass
    self.tableView.backgroundView = nil;
    [[self contentView] addSubview:self.tableView];
}

- (NSMutableDictionary *)sectionFooters {
    if (!_sectionFooters) {
        _sectionFooters = [[NSMutableDictionary alloc] init];
    }
    return _sectionFooters;
}

- (NSMutableDictionary *)sectionHeaders {
    if (!_sectionHeaders) {
        _sectionHeaders = [[NSMutableDictionary alloc] init];
    }
    return _sectionHeaders;
}

#pragma mark - TableViewHelper

- (void)selectCell:(UITableViewCell *)cell {
    if ([cell respondsToSelector:@selector(setSelectedStyle:)]) {
        [cell performSelector:@selector(setSelectedStyle:) withObject:@"YES"];
    }
}

- (void)deselectCell:(UITableViewCell *)cell {
    if ([cell respondsToSelector:@selector(setSelectedStyle:)]) {
        [cell performSelector:@selector(setSelectedStyle:) withObject:@"NO"];
    }
}

- (void)setCellValueForTableViewCell:(UITableViewCell *)cell withOpertionItemActionParameterValue:(OperationItemActionParameterValue *)possibleValue forParameterType:(NSString *)parameterType{
    
    // we have values to select
    if ([parameterType isEqualToString:kDynamicListParameter]) {
        cell.textLabel.text = [possibleValue content];

        NSMutableArray *currentValues = self.operationItemActionParameter.parameterValue.operationItemActionParameterValues;
        if (currentValues.count) {
            NSUInteger foundIndex = [currentValues indexOfObject:possibleValue];
            if (foundIndex != NSNotFound) {
                [[self selectedItems] addObject:possibleValue];
            }
        }
    } else if (self.operationItemActionParameter.visiblePossibleValues.count) {
        // single select static list (default)
        cell.textLabel.text = [possibleValue content];
        if ([possibleValue isDefaultValue] && [possibleValue isRequired]) {
            cell.textLabel.text = [cell.textLabel.text stringByAppendingString:@"*"];
        }
        // cell has current value?
        if ([possibleValue isEqual:[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValue]]) {
            [self setSelectedItem:possibleValue];
        }
    }

    if ([[self selectedItems] indexOfObject:possibleValue] != NSNotFound) {
        [self selectCell:cell];
    } else {
        [self deselectCell:cell];
    }
}

- (BOOL)didUncheckTableViewCellForOperationItemActionParameterValue:(OperationItemActionParameterValue *)paramValue atIndexPath:(NSIndexPath *)indexPath{
    
    BOOL isRequired = [[self operationItemActionParameter] isRequired];

    // uncheck handling
    if ([[self selectedItems] indexOfObject:paramValue] != NSNotFound) {
        // is already selected, don't deselect to 0
        if (!(isRequired && [[self selectedItems] count] < 2)) {
            [[self selectedItems] removeObject:paramValue];
            [[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValues] removeObject:paramValue];
            [self deselectCell:[self.tableView cellForRowAtIndexPath:indexPath]];
            [self valueChanged];
        }
        [self.tableView deselectRowAtIndexPath:indexPath animated:NO];
        return YES;
    }

    return NO;
}

- (NSArray *)sourceItems {
    return [[self operationItemActionParameter] visiblePossibleValues];
}

- (NSArray *)additionalSourceItems {
    return nil;
}

- (NSMutableArray *)sectionAwareActionParameterValues {
    if (!_sectionAwareActionParameterValues) {
        
        _sectionAwareActionParameterValues = [[NSMutableArray alloc] init];
        NSMutableArray *section0 = [[NSMutableArray alloc] init];
        
        NSMutableArray *section1;
        for (id val in [self sourceItems]) {
            if ([val isKindOfClass:[OperationItemActionParameterValue class]]) {
                OperationItemActionParameterValue *paramVal = (OperationItemActionParameterValue *) val;
                if ([paramVal.content isKindOfClass:[OperationItemActionParameter class]]) {
                    if (!paramVal.isHidden) {
                        if (!section1) {
                            section1 = [[NSMutableArray alloc] init];
                            [_sectionAwareActionParameterValues addObject:section1];
                        }
                        [section1 addObject:paramVal.content];
                    }
                    
                } else {
                    if (!paramVal.isHidden) {
                        [section0 addObject:paramVal];
                    }
                }
            }
        }
        
        if (self.additionalSourceItems) {
            [section0 addObjectsFromArray:self.additionalSourceItems];
        }
        
        if (section0.count || self.operationItemActionParameter.isManualParameterType) {
            [_sectionAwareActionParameterValues insertObject:section0 atIndex:0];
        }
    }
    return _sectionAwareActionParameterValues;
}

- (id)sourceItemAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionParameterValue *paramValue;
    if (!self.operationItemActionParameter.isManualParameterType) {
        paramValue = [[[self sectionAwareActionParameterValues] objectAtIndex:indexPath.section] objectAtIndex:indexPath.row];
    }
    return paramValue;
}

- (NSMutableArray *)selectedItems {
    if (!_selectedItems) {
        _selectedItems = [[NSMutableArray alloc] init];
    }
    return _selectedItems;
}

- (void)setSelectedItem:(OperationItemActionParameterValue *)selectedItem {
    if (!selectedItem) {
        if ([[self selectedItems] count] == 1) {
            [[self selectedItems] removeObjectAtIndex:0];
        }
        return;
    }

    [[self selectedItems] removeAllObjects];
    [[self selectedItems] addObject:selectedItem];
}

- (OperationItemActionParameterValue *)selectedItem {
    if (![self selectedItems] || [[self selectedItems] count] == 0) {
        return nil;
    }
    return [[self selectedItems] objectAtIndex:0];
}

- (void)deselectCellAtIndexPath:(NSIndexPath *)indexPath { 
    [self deselectCell:[[self tableView] cellForRowAtIndexPath:indexPath]];
    [self setSelectedItem:nil];
}

- (void)selectCellAtIndexPath:(NSIndexPath *)indexPath {
    NSIndexPath *oldPath = [self indexPathForCurrentSelectedItem];

    [self deselectCellAtIndexPath:oldPath];

    [self selectCell:[[self tableView] cellForRowAtIndexPath:indexPath]];
    [self setSelectedItem:[self sourceItemAtIndexPath:indexPath]];
}

- (void)selectTableViewCellForOperationItemActionParameterValue:(OperationItemActionParameterValue *)paramValue
                  forMaxiumSelectionCount:(NSUInteger)maximumSelectionCount
                              atIndexPath:(NSIndexPath *)indexPath{
    
    // uncheck handling
    if ([self didUncheckTableViewCellForOperationItemActionParameterValue:paramValue atIndexPath:indexPath]) {
        return;
    }
    
    UITableViewCell *cell = [self.tableView cellForRowAtIndexPath:indexPath];
    if (maximumSelectionCount == 1) {
        [self selectCell:cell];
        [[self selectedItems] addObject:paramValue];
        [[[self operationItemActionParameter] parameterValue] setOperationItemActionParameterValue:paramValue];
    }
    
    if (self.selectedItems.count >= maximumSelectionCount) {
        if (maximumSelectionCount == 1) {
            // deselect the other cell and select this one
            [self selectCellAtIndexPath:indexPath];
        }
        return;
    }
    
    if (maximumSelectionCount > 1) {
        [self selectCell:cell];
        [[self selectedItems] addObject:paramValue];
        [[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValues] addObject:paramValue];
    }
}

- (NSIndexPath *)indexPathForCurrentSelectedItem {
    return [NSIndexPath indexPathForRow:
            [[[self sectionAwareActionParameterValues] objectAtIndex:0]
             indexOfObject:[self selectedItem]]
                              inSection:0];
}

- (NSString *)titleForSectionHeader {
    if (self.hasNoResults) {
        return @"";
    }
    return [Common localizedStringWithLocalisationPrefix:@"BaseOperationItemActionParameterValuesTableViewController.titleForSectionHeader"];
}

- (NSString *)titleForSectionFooter {
    if (self.hasNoResults) {
        return @"";
    }
    
    NSString *description = [[self operationItemActionParameter] information];
    if (!description.length 
        && !self.operationItemActionParameter.isRequired
        && self.operationItemActionParameter.visiblePossibleValues.count > 1
        && ![Common string:self.operationItemActionParameter.type isEqualToString:kDynamicListParameter]) {
        
        // we need to show the user which value is default if he doesn't select anything
        if (self.operationItemActionParameter.isUpdateActionParameterValue) {
            description = [NSString stringWithFormat:
                           [Common localizedStringWithLocalisationPrefix:@"BaseOperationItemActionParameterValuesTableViewController.titleForSectionFooterUpdate"], self.operationItemActionParameter.operationItemActionParameterDefaultValue.content];
        } else {
            description = [Common localizedStringWithLocalisationPrefix:@"BaseOperationItemActionParameterValuesTableViewController.titleForSectionFooter"];
        }
    }
    return description; 
}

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

#pragma mark - TableView Delegates

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    UIView *view = [UTThemeManager tableView:self.tableView viewForHeaderWithSectionTitle:[self tableView:tableView titleForHeaderInSection:section]];
    if (view) {
        [self.sectionHeaders setObject:view forKey:[NSNumber numberWithInt:section]];
        return view.frame.size.height;
    }
    return UITableViewAutomaticDimension;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    return (self.hasNoResults) ? nil :  [self.sectionHeaders objectForKey:[NSNumber numberWithInt:section]];
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    return [self titleForSectionHeader];
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    UIView *view = [UTThemeManager tableView:self.tableView viewForFooterWithText:[self tableView:tableView titleForFooterInSection:section]];
    if (view) {
        [self.sectionFooters setObject:view forKey:[NSNumber numberWithInt:section]];
        return view.frame.size.height;
    }
    return UITableViewAutomaticDimension;
}

- (UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section {
    return [self.sectionFooters objectForKey:[NSNumber numberWithInt:section]];
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
    return (section == 0) ? [self titleForSectionFooter] : nil;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NSInteger count;
    if (section == 0 && self.hasNoResults) {
       // we need one row for cell for the "Empty message"
        return 1;
    }

    count = [[[self sectionAwareActionParameterValues] objectAtIndex:section] count];
    
    // in case we have complex value manual input with(!) aditional Parameter
    if ([[self operationItemActionParameter] isManualParameterType]) {
        count++;
    }

    return count;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    NSInteger count = self.sectionAwareActionParameterValues.count;
    
    if (count == 0) {
        // we need one row for cell for the "Empty message"
        self.noResults = YES;
        self.tableView.allowsSelection = NO;
        count = 1;
    } else {
        self.noResults = NO;
        self.tableView.allowsSelection = YES;
    }
    return count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    return nil;
}


#pragma mark-

- (void)willRotateToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation duration:(NSTimeInterval)duration {
    // onlo on iPhone the rotation makes a difference in the visualisation!
    if (!Common.isIPad) {
        [self.tableView reloadData];
    }
}


@end
