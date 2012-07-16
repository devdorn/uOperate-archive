//
//  OperationItemActionParameterValuesViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 20.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParameterValuesViewController.h"
#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameterComplexValue.h"
#import "OperationItemActionParameter.h"
#import "FormFieldCell.h"
#import "BaseCustomCell.h"
#import "OperationsStore.h"
#import "Server.h"

#import "OperationItemActionParametersViewController.h"

#define kEmptyResult @"EmptyResult"
#define kFormFieldTableViewIdentifier @"FormFieldCell"

@implementation OperationItemActionParameterValuesViewController
@synthesize tableView = _tableView;
@synthesize selectedItems = _selectedItems;

- (void)loadView {
    [super loadView];
    
    self.tableView = [[UITableView alloc] initWithFrame:self.contentView.frame style:UITableViewStyleGrouped];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.backgroundColor = [UIColor clearColor];
    
    [[self contentView] addSubview:self.tableView];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // dynamic value handling
    if ([self.operationItemActionParameter.type isEqualToString:kDynamicListParameter]) {
        if ([self.operationItemActionParameter.dataSourceKey isEqualToString:kDataSourceKeyServerList]) {
            NSArray *serverList = [[OperationsStore sharedStore] fetchServerList];
            self.operationItemActionParameter.possibleValues = [self operationItemActionParameterValuesForList:serverList];
        }
        
        UISearchBar *searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(0, 0, self.tableView.frame.size.width, 45)];
        searchBar.delegate = self;
        self.tableView.tableHeaderView = searchBar;
    }
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self.tableView reloadData];
}

#pragma mark - FormFieldCellDelegate
- (BOOL)formFieldShouldReturnWithText:(NSString *)text {
//    XLog();
    
    if (self.operationItemActionParameter.validationExpression.length && text.length) {
        NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:self.operationItemActionParameter.validationExpression
                                                                               options:NSRegularExpressionCaseInsensitive 
                                                                                 error:nil];
        NSUInteger numberOfMatches = [regex numberOfMatchesInString:text
                                                            options:0
                                                              range:NSMakeRange(0, [text length])];  
        if (numberOfMatches == 0) {
            return NO;
        }
    }
    
    OperationItemActionParameterValue *paramVal = self.operationItemActionParameter.parameterValue.operationItemActionParameterValue;

    if (!paramVal) { 
        paramVal = [[OperationItemActionParameterValue alloc] initWithType:self.operationItemActionParameter.type content:text andOperationItemActionParameter:self.operationItemActionParameter];
        self.operationItemActionParameter.parameterValue.operationItemActionParameterValue = paramVal;
        [self valueChanged];            
    } else {
        NSString *oldVal = [paramVal content]; 
        if (!text.length) {
            [paramVal setContent:nil];
            [self valueChanged];            
        } else {
            if (![oldVal isEqualToString:text]) {
                [paramVal setContent:text];
                [self valueChanged];            
            }
        }
    }
    
    [[self view] endEditing:YES];
    
    // only for number cell go back after input(?)
    if ([self.operationItemActionParameter.type isEqualToString:kDynamicListParameter]) {
        [[self navigationController] popViewControllerAnimated:YES];
    }

    return YES;
}

- (void)filterItemsWithSearchText:(NSString *)searchText {
    if (!searchText || searchText.length == 0) {
        _isSearching = NO;
        [self.tableView reloadData];
        return;
    }
    
    _isSearching = YES;
    
    NSArray *searchResult; 
    if ([self.operationItemActionParameter.dataSourceKey isEqualToString:kDataSourceKeyServerList]) {
        searchResult = [[OperationsStore sharedStore] searchForServerWithServerName:searchText];
    }
    
    _filteredItems = [self operationItemActionParameterValuesForList:searchResult];
    [self.tableView reloadData];
}

#pragma mark - SearchBarDelegate

- (void)searchBarTextDidBeginEditing:(UISearchBar *)searchBar {
    [searchBar setShowsCancelButton:YES animated:YES];
}

- (void)searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)searchText {
    // TODO: Check performance of this!!
    [self filterItemsWithSearchText:searchText];
}

- (void)searchBarSearchButtonClicked:(UISearchBar *)searchBar {
    [self filterItemsWithSearchText:searchBar.text];
    [searchBar resignFirstResponder];
}

- (void)searchBarCancelButtonClicked:(UISearchBar *)searchBar {
    [searchBar setShowsCancelButton:NO animated:YES];
    [searchBar resignFirstResponder];
    searchBar.text = @"";
    _isSearching = NO;
    [self.tableView reloadData];
}

#pragma mark - Table Helper

- (NSMutableArray *)selectedItems {
    if (!_selectedItems) {
        _selectedItems = [[NSMutableArray alloc] init];
    }
    return _selectedItems;
}

- (void)setSelectedItem:(OperationItemActionParameterValue *)selectedItem {
    if (![self selectedItems]) {
        [self setSelectedItems:[NSMutableArray arrayWithObject:selectedItem]];
    } else {
        [[self selectedItems] removeAllObjects];
        [[self selectedItems] addObject:selectedItem];
    }
}

- (OperationItemActionParameterValue *)selectedItem {
    if (![self selectedItems] || [[self selectedItems] count] == 0) {
        return nil;
    }
    return [[self selectedItems] objectAtIndex:0];
}

- (void)selectCell:(UITableViewCell *)cell {
	[cell setAccessoryType:UITableViewCellAccessoryCheckmark];
	[[cell textLabel] setTextColor:SELECTED_CELL_LABEL_COLOR];
}

- (void)deselectCell:(UITableViewCell *)cell {
	[cell setAccessoryType:UITableViewCellAccessoryNone];
	[[cell textLabel] setTextColor:[UIColor darkTextColor]];
}

- (void)deSelectCellAtIndexPath:(NSIndexPath *)indexPath { 
    [self selectCellAtIndexPath:indexPath];
    [self deselectCell:[[self tableView] cellForRowAtIndexPath:indexPath]];
}

- (void)selectCellAtIndexPath:(NSIndexPath *)indexPath {
    NSIndexPath *oldPath = [NSIndexPath indexPathForRow:
                            [[self dataSourceItems] indexOfObject:[self selectedItem]] inSection:0];
    
    [self deselectCell:[[self tableView] cellForRowAtIndexPath:oldPath]];
    [self selectCell:[[self tableView] cellForRowAtIndexPath:indexPath]];
    [self setSelectedItem:[self dataSourceItemAtIndexPath:indexPath]];
}

- (UITableViewCell*)dequeueReusableCellWithIdentifier:(NSString *)identifier andCustomCellName:(NSString *)customCellName {
    UITableViewCell *cell; 
    
    if ([identifier isEqualToString:kNumericParameter]
        || [identifier isEqualToString:kStringParameter]) {
        cell = [[self tableView] dequeueReusableCellWithIdentifier:kFormFieldTableViewIdentifier];
        if (!cell) {
            UINib *nib = [UINib nibWithNibName:@"FormFieldCell" bundle:nil];
            [[self tableView] registerNib:nib forCellReuseIdentifier:kFormFieldTableViewIdentifier];
            cell = [[self tableView] dequeueReusableCellWithIdentifier:kFormFieldTableViewIdentifier];
        }
        FormFieldCell *ffCell = (FormFieldCell *)cell;
        ffCell.delegate = self;
        ffCell.validationExpression = self.operationItemActionParameter.validationExpression;
        if ([identifier isEqualToString:kNumericParameter]) {
            ffCell.textField.keyboardType = UIKeyboardTypeNumberPad;
        }
    } else if (customCellName.length) {
        cell = [[self tableView] dequeueReusableCellWithIdentifier:customCellName];
    } else {
        cell = [[self tableView] dequeueReusableCellWithIdentifier:identifier];
    }

    if (cell) {
        return cell;
    }
    
    if ([identifier isEqualToString:kEmptyResult]) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
        cell.textLabel.text = NSLocalizedString(@"nothing found", @"in tablecell");
    } else if (customCellName.length) {
        UINib *nib = [UINib nibWithNibName:customCellName bundle:nil];
        [[self tableView] registerNib:nib forCellReuseIdentifier:customCellName];
        cell = [[self tableView] dequeueReusableCellWithIdentifier:customCellName];
        if ([cell isKindOfClass:[BaseFormFieldCell class]]) {
            ((BaseFormFieldCell *) cell).delegate = self;
            ((BaseFormFieldCell *) cell).validationExpression = self.operationItemActionParameter.validationExpression;
        }
    } else {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    
    return cell;
}

- (NSArray *)dataSourceItems {
    if (_isSearching) {
        return _filteredItems;
    } else {
        return [[self operationItemActionParameter] validPossibleValues];
    }
}

- (NSMutableArray *)sectionAwareActionParameterValues {
    NSMutableArray *sectionAwareValues = [[NSMutableArray alloc] init];
    NSMutableArray *section0 = [[NSMutableArray alloc] init];
    [sectionAwareValues addObject:section0];

    NSMutableArray *section1;
    for (OperationItemActionParameterValue *val in [self dataSourceItems]) {
        if ([val.content isKindOfClass:[OperationItemActionParameter class]]) {
            if (!section1) {
                section1 = [[NSMutableArray alloc] init];
                [sectionAwareValues addObject:section1];
            }
            [section1 addObject:val.content];
        } else {
            [section0 addObject:val];
        }
    }
    return sectionAwareValues;
}

- (OperationItemActionParameterValue *)dataSourceItemAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionParameterValue *paramValue;

    if (_isSearching) {
        paramValue = [[self dataSourceItems] objectAtIndex:indexPath.row];
    } else {
        if (![[self operationItemActionParameter] isManualParameterType]) {
            paramValue = [[[self sectionAwareActionParameterValues] objectAtIndex:indexPath.section] objectAtIndex:indexPath.row];
        }
    }

    return paramValue;
}

#pragma mark - TableViewDelegate

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    NSString *headerText = nil;

    if (section == 0) {
        if ([[self operationItemActionParameter] isManualParameterType]) {
            headerText = NSLocalizedString(@"Value", @"Value (eg. in TableHeader)");    
        } else {
            headerText = [self titleForSectionHeader];
        }
    }

    return headerText;
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
    return (section == 0) ? [self titleForSectionFooter] : nil;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    NSInteger sections = [[self sectionAwareActionParameterValues] count];
//    XLog(@"sections = %d", sections);
    return sections;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NSInteger count = [[[self sectionAwareActionParameterValues] objectAtIndex:section] count];
   
    // in case we have complex value manual input with(!) aditional Parameter
    if ([[self operationItemActionParameter] isManualParameterType]) {
        count++;
    }

    if (count == 0) {
        count = 1;
        _hasNoResults = YES;
    } else {
        _hasNoResults = NO;
    }
    
    return count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {

    if (_hasNoResults) {
        return [self dequeueReusableCellWithIdentifier:kEmptyResult andCustomCellName:nil];
    }
    
    NSString *cellType = [[self operationItemActionParameter] type];
    UITableViewCell *cell;
    OperationItemActionParameterValue *possibleValue;
    
    id currentItem  = [self dataSourceItemAtIndexPath:indexPath];
    
    if (currentItem) {
        // parameter in value
        if ([currentItem isKindOfClass:[OperationItemActionParameter class]]) {
            OperationItemActionParameter *param = [self.operationItemActionParameter operationItemActionParameterWithValue:(OperationItemActionParameter *) currentItem];
            return [OperationItemActionParametersViewController tableView:tableView cellForOperationItemActionParameter:param andIndexPath:indexPath];
        } 
    }
    
    possibleValue = currentItem;
    
    // Custom cell!!
    if (possibleValue.customCellName.length) {
        cell = [self dequeueReusableCellWithIdentifier:cellType andCustomCellName:possibleValue.customCellName];
        [(BaseCustomCell *)cell setRawValue:[[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValue] content]];
        return cell;
    }

    // default cell behavior
    cell = [self dequeueReusableCellWithIdentifier:cellType andCustomCellName:nil];        
    
    if (possibleValue) {
        // we have values to select
        if ([cellType isEqualToString:kStaticListParameter]) {
            cell.textLabel.text = [possibleValue content];
            if ([possibleValue isDefaultValue] && [possibleValue isRequired]) {
                // TBD underline!
                // it's not easy!!
                cell.textLabel.text = [cell.textLabel.text stringByAppendingString:@"*"];
            } 
            // cell has current value?
            if ([possibleValue isEqual:[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValue]]) {
                [self setSelectedItem:possibleValue];    
            }
        }
        
        if ([cellType isEqualToString:kDynamicListParameter]) {
            cell.textLabel.text = [possibleValue content];
            // cell has current value?
            if ([[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValues] indexOfObject:possibleValue] 
                < [[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValues] count]) {
                [[self selectedItems] addObject:possibleValue];    
            }
        }
        
        if ([[self selectedItems] indexOfObject:possibleValue] < [[self selectedItems] count]) {
            [self selectCell:cell];
        } else {
            [self deselectCell:cell];
        }
    } else {
        // we have to typ value manual
        if ([cellType isEqualToString:kNumericParameter]
            || [cellType isEqualToString:kStringParameter]) {
            FormFieldCell *ffCell = (FormFieldCell *)cell;
            [ffCell setRawValue:[[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValue] content]];
        }
    }
            
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
   
    if (_hasNoResults) {
        [tableView deselectRowAtIndexPath:indexPath animated:NO];
        return;
    }
    
    id currentItem  = [self dataSourceItemAtIndexPath:indexPath];
    
    // "Param as value?"
    if ([currentItem isKindOfClass:[OperationItemActionParameter class]]) {
        OperationItemActionParameter *param = [self.operationItemActionParameter operationItemActionParameterWithValue:(OperationItemActionParameter *) currentItem];
        
        if (!param || param.isDisabled) {
            [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
            return;
        }
        
        BaseOperationItemActionParameterValuesViewController *valuesController;
        
        if ([param.type isEqualToString:kCustomControlParameter]) {
            Class myClass = NSClassFromString(param.customValuesControllerName);
            valuesController = [(BaseOperationItemActionParameterValuesViewController *) [myClass alloc] initWithOperationItemActionParameter:param];
        } else {
            valuesController = [[OperationItemActionParameterValuesViewController alloc] initWithOperationItemActionParameter:param];
        }
        
        valuesController.delegate = self;
        
        [[self navigationController] pushViewController:valuesController animated:YES];
        [tableView deselectRowAtIndexPath:indexPath animated:YES];
        
        return;
    }

    // default behavior
    OperationItemActionParameterValue *paramValue = currentItem;

    BOOL isRequired = [[self operationItemActionParameter] isRequired];
    NSString *type = [[self operationItemActionParameter] type];
    
    // uncheck handling
    if ([[self selectedItems] indexOfObject:paramValue] < [[self selectedItems] count]) {
        // is already selected, don't deselect to 0
        if (!(isRequired && [[self selectedItems] count] < 2)) {
            [[self selectedItems] removeObject:paramValue];
            [[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValues] removeObject:paramValue];
            [self deselectCell:[tableView cellForRowAtIndexPath:indexPath]];
            [self valueChanged];
        }
        [tableView deselectRowAtIndexPath:indexPath animated:YES];
        return;
    }
    
    // check handling
    if ([type isEqualToString:kStaticListParameter]) {
        // single select static list
        [self selectCellAtIndexPath:indexPath];
        [[[self operationItemActionParameter] parameterValue] setOperationItemActionParameterValue:paramValue];
        [self valueChanged];
    } else if ([type isEqualToString:kDynamicListParameter]) {
        // multi select dynam. list
        [[self selectedItems] addObject:paramValue];
        [[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValues] addObject:paramValue];
        [self selectCell:[tableView cellForRowAtIndexPath:indexPath]];
        [self valueChanged];
    }
    
   [tableView deselectRowAtIndexPath:indexPath animated:YES];
}

@end
