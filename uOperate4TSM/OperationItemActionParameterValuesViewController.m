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
#define kFormFieldCellIdentifier @"FormFieldCell"

@implementation OperationItemActionParameterValuesViewController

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

#pragma mark - FormFieldCellDelegate
- (BOOL)textFieldShouldReturn:(BaseFormFieldCell *)baseFormFieldCell {
    NSString *text = baseFormFieldCell.value;
    BOOL changed = NO;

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
    
    OperationItemActionParameterValue *paramVal;
    // get param (if not pre-defined!)
    if (![self.operationItemActionParameter.visiblePossibleValues containsObject:self.operationItemActionParameter.parameterValue.operationItemActionParameterValue]) {
        paramVal = self.operationItemActionParameter.parameterValue.operationItemActionParameterValue;
    }

    if (!paramVal) { 
        if (text.length) {
            paramVal = [[OperationItemActionParameterValue alloc] initWithType:self.operationItemActionParameter.type content:text andOperationItemActionParameter:self.operationItemActionParameter];
            self.operationItemActionParameter.parameterValue.operationItemActionParameterValue = paramVal;
        }
        changed = YES;
    } else {
        NSString *oldVal = [paramVal content]; 
        if (!text.length) {
            paramVal = nil;
            changed = YES;
        } else {
            if (![oldVal isEqualToString:text]) {
                [paramVal setContent:text];
                changed = YES;
            }
        }
    }
    
    // for custom cells we need the customCell name for later use (like dertmine value at de-frost/frosting params)
    paramVal.customCellName = baseFormFieldCell.type;

    if (changed) {
        [self valueChanged];
    }
    
    [[self view] endEditing:YES];
    
    // only for number cell go back after input(?)
    if ([self.operationItemActionParameter.type isEqualToString:kNumericParameter]) {
        [[self navigationController] popViewControllerAnimated:YES];
    }

    return YES;
}

- (void)formFieldIsEditing:(BOOL)isEditing {
    if (isEditing) {
        // deselect other cells
        self.operationItemActionParameter.parameterValue.operationItemActionParameterValue = nil;
        [self deselectCellAtIndexPath:[self indexPathForCurrentSelectedItem]];
    } 
}

- (void)reloadTableData {
    self.sectionAwareActionParameterValues = nil;
    [self.tableView reloadData];
}

- (void)filterItemsWithSearchText:(NSString *)searchText {
    if (!searchText || searchText.length == 0) {
        _isSearching = NO;
        [self reloadTableData];
        return;
    }
    
    _isSearching = YES;
    
    NSArray *searchResult; 
    if ([self.operationItemActionParameter.dataSourceKey isEqualToString:kDataSourceKeyServerList]) {
        searchResult = [[OperationsStore sharedStore] searchForServerWithServerName:searchText];
    }
    
    _filteredItems = [self operationItemActionParameterValuesForList:searchResult];
    [self reloadTableData];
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
    [self reloadTableData];
}

#pragma mark - Table Helper

- (UITableViewCell *)dequeueReusableCellWithIdentifier:(NSString *)identifier andCustomCellName:(NSString *)customCellName {
    UITableViewCell *cell; 
    
    if ([identifier isEqualToString:kNumericParameter]
        || [identifier isEqualToString:kStringParameter]) {
        cell = [[self tableView] dequeueReusableCellWithIdentifier:kFormFieldCellIdentifier];
        if (!cell) {
            UINib *nib = [UINib nibWithNibName:@"FormFieldCell" bundle:nil];
            [[self tableView] registerNib:nib forCellReuseIdentifier:kFormFieldCellIdentifier];
            cell = [[self tableView] dequeueReusableCellWithIdentifier:kFormFieldCellIdentifier];
        }
        FormFieldCell *ffCell = (FormFieldCell *)cell;
        ffCell.delegate = self;
        ffCell.validationExpression = self.operationItemActionParameter.validationExpression;
        if ([identifier isEqualToString:kNumericParameter]) {
            ffCell.textField.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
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
            ((BaseFormFieldCell *) cell).type = customCellName;
        }
    } else {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    
    return cell;
}

- (NSArray *)dataSourceItems {
    NSArray *result;
    if (_isSearching) {
        result =  _filteredItems;
    } else {
        result =  [super dataSourceItems];
    }
    return result;
}

- (id)dataSourceItemAtIndexPath:(NSIndexPath *)indexPath {
    if (_isSearching) {
        return [[self dataSourceItems] objectAtIndex:indexPath.row];
    } else {
        return [super dataSourceItemAtIndexPath:indexPath];
    }
}

#pragma mark - TableViewDelegate

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    CGFloat result = tableView.rowHeight;

    // little weired but sadly only the cell should know it's height for sure
    id currentItem  = [self dataSourceItemAtIndexPath:indexPath];
    if ([currentItem isKindOfClass:[OperationItemActionParameterValue class]]) {
        OperationItemActionParameterValue *paramValue = (OperationItemActionParameterValue *)currentItem;
        if (paramValue.customCellName) {
            Class customClass = NSClassFromString(paramValue.customCellName);
            result = [[customClass performSelector:@selector(cellHeight)] floatValue];
        }
    }
    
    return result;
}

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

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NSInteger count = [super tableView:tableView numberOfRowsInSection:section];

    if (count == 0) {
        count = 1;
        _hasNoResults = YES;
    } else {
        _hasNoResults = NO;
    }
    
        XLog(@"count %d",count);
    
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
    
    // custom cell
    if (possibleValue && possibleValue.customCellName.length) {
        cell = [self dequeueReusableCellWithIdentifier:cellType andCustomCellName:possibleValue.customCellName];
        [(BaseCustomCell *)cell setRawValue:[[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValue] content]];
        return cell;
    }

    // default cell behavior
    cell = [self dequeueReusableCellWithIdentifier:cellType andCustomCellName:nil];        
    
    if (possibleValue) {
        [self setCellValueForTableViewCell:cell withOpertionItemActionParameterValue:possibleValue forParameterType:self.operationItemActionParameter.type];
    } else {
        // we have manual typed value
        if ([cellType isEqualToString:kNumericParameter]
            || [cellType isEqualToString:kStringParameter]) {
            FormFieldCell *ffCell = (FormFieldCell *)cell;
            id content = [[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValue] content];
            [ffCell setRawValue:content];
            if (!content) {
                ffCell.textField.placeholder = NOTSET_STRING; 
            }
        }
    }
            
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
   
    if (_hasNoResults) {
        [tableView deselectRowAtIndexPath:indexPath animated:NO];
        return;
    }
    
    // we need to post this notification for e.g. custom cells with textfields
    [[NSNotificationCenter defaultCenter] postNotificationName:NOTIFICATION_CELL_SELECTED
                                                        object:tableView
                                                      userInfo:[NSDictionary dictionaryWithObjectsAndKeys:
                                                                indexPath, kSelectedCellIndexPath,
                                                                tableView, kSelectedCellTableView, nil]];
    
    id currentItem  = [self dataSourceItemAtIndexPath:indexPath];
    
    // "Param as value?"
    if ([currentItem isKindOfClass:[OperationItemActionParameter class]]) {
        OperationItemActionParameter *param = [self.operationItemActionParameter operationItemActionParameterWithValue:(OperationItemActionParameter *) currentItem];
        
        if (!param || param.isDisabled) {
            [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
            return;
        }
        
        BaseOperationItemActionParameterValuesViewController *valuesController;
        
        if (param.customValuesControllerName) {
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
    
         
    // uncheck handling
    if ([self didUncheckTableViewCellForOperationItemActionParameterValue:paramValue atIndexPath:indexPath]) {
        return;
    }    
    
    // custom cell!
    if (paramValue.customCellName.length) {
        [tableView deselectRowAtIndexPath:indexPath animated:YES];
        return;
    }
    
    // check handling
    NSString *type = [[self operationItemActionParameter] type];
    if ([type isEqualToString:kDynamicListParameter]) {
        // multi select dynam. list
        [[self selectedItems] addObject:paramValue];
        [[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValues] addObject:paramValue];
        [self selectCell:[tableView cellForRowAtIndexPath:indexPath]];
        [self valueChanged];
    } else if (self.operationItemActionParameter.visiblePossibleValues.count) {
        // single select static list (default)
        [self selectCellAtIndexPath:indexPath];
        [[[self operationItemActionParameter] parameterValue] setOperationItemActionParameterValue:paramValue];
        [self valueChanged];
    }

    [tableView deselectRowAtIndexPath:indexPath animated:YES];
}

@end
