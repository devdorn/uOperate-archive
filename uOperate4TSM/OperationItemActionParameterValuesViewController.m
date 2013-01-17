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
#import "BaseCell.h"
#import "BaseCustomCell.h"
#import "TextViewCell.h"
#import "OperationsStore.h"
#import "TsmServer.h"
#import "BaseUITableViewController.h"
#import "SVProgressHUD.h"
#import "Session.h"

#import "OperationItemActionParametersViewController.h"

#define kEmptyResult @"EmptyResult"

@interface OperationItemActionParameterValuesViewController()
{
    BOOL _isSearching;
    NSMutableArray *_filteredItems;
    NSMutableArray *_dynamicListDataSourceItems;
}
@end

@implementation OperationItemActionParameterValuesViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // dynamic value handling
    if ([Common string:self.operationItemActionParameter.type isEqualToString:kDynamicListParameter]) {
        [self loadDynamicData];
        UISearchBar *searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(0, 0, self.tableView.frame.size.width, 45)];
        searchBar.delegate = self;
        self.tableView.tableHeaderView = searchBar;
    }
}

- (void)loadDynamicData {
    [SVProgressHUD show];
    
    if ([Common string:self.operationItemActionParameter.dataSourceKey isEqualToString:kDataSourceKeyServerList]) {
        [[OperationsStore sharedStore] loadServersWithRequestIdentifier:self andBlock:^(id data, NSError *error)
        {
            [self handleDynamicData:data error:error];
        }];
    } else if ([Common string:self.operationItemActionParameter.dataSourceKey isEqualToString:kDataSourceKeyLibraryList]) {
        [[OperationsStore sharedStore] loadOperationItemsForServer:[Session sharedSession].currentServer withOperationItemTyp:OperationItemTypeLibrary withRequestIdentifier:self
                                                          andBlock:^(id data, NSError *error)
        {
            [self handleDynamicData:data error:error];
        }];
    } else if ([Common string:self.operationItemActionParameter.dataSourceKey isEqualToString:kDataSourceKeyStoragePoolList]) {
        [[OperationsStore sharedStore] loadOperationItemsForServer:[Session sharedSession].currentServer withOperationItemTyp:OperationItemTypeStoragePool withRequestIdentifier:self
                                                          andBlock:^(id data, NSError *error)
        {
         
        id filteredData = data;
        if (!error) {
            // Filter data depending on current action and parameter (case insensitive ;))
            if ([Common string:self.operationItemActionParameter.name isEqualToString:@"copy_pool_name"]) {
                  // only Pooltype == COpy
                filteredData = [[Common filterArray:data withKey:@"storagePoolType" hasValue:@"copy"] mutableCopy];
            }
            if ([Common string:self.operationItemActionParameter.name isEqualToString:@"active-data_pool_name"]) {
                // only Pooltype == ACTIVEdata
                filteredData = [[Common filterArray:data withKey:@"storagePoolType" hasValue:@"activedata"] mutableCopy];
            }
            
            if ([Common string:self.operationItemActionParameter.name isEqualToString:@"COPYSTGpools"]) {
                // only Pooltype == copy + Mehrfachauswahl!
                filteredData = [[Common filterArray:data withKey:@"storagePoolType" hasValue:@"copy"] mutableCopy];
                self.operationItemActionParameter.maxDynamicListValueSelection = 0;
            }
          }

        [self handleDynamicData:filteredData error:error];
       
      }];
    } else {
        [SVProgressHUD dismiss];
    }
}

- (void)handleDynamicData:(id)data error:(NSError *)error {
    if (!error) {
        self.operationItemActionParameter.possibleValues = [self operationItemActionParameterValuesForList:data];
        _dynamicListDataSourceItems = data;
        [self reloadTableData];
        [SVProgressHUD dismiss];
    } else {
        [SVProgressHUD dismiss];
        UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{
            [self cancel:self];
        }];
        [alert show];
    }
}

- (BOOL)validTextInput:(NSString *)text {
    BOOL result;
    
    if (text.length) {
        NSUInteger numberOfMatches = 0;
        
        for (NSString *expr in self.operationItemActionParameter.validationExpressions) {
            NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:expr                                                                               options:NSRegularExpressionCaseInsensitive error:nil];
            
            numberOfMatches = [regex numberOfMatchesInString:text
                                                     options:0
                                                       range:NSMakeRange(0, [text length])];
            if (numberOfMatches > 0) {
                break;
            }
        }
        
        // valid?
        result =  (numberOfMatches > 0);
        
    } else {
        // empty always valid
        result = YES;
    }

    return result;
}

- (void)handleTextInputForText:(NSString *)text forCustomCell:(BaseCustomCell *)customCell{
    
    BOOL changed = NO;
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
    
    // for custom cells we need the customCell name for later use (like determine value at de-frost/frosting params)
    paramVal.customCellName = customCell.type;
    
    if (changed) {
        [self valueChanged];
    }
    
    [[self view] endEditing:YES];
}

#pragma mark - FormFieldCellDelegate
- (BOOL)textFieldShouldReturn:(BaseFormFieldCell *)baseFormFieldCell {
    NSString *text = baseFormFieldCell.value;

    BOOL valid = [self validTextInput:text];
    if (!valid) {
        return NO;
    }
    
    [self handleTextInputForText:text forCustomCell:baseFormFieldCell];
    
    // only for number cell go back after input(?)
    if ([Common string:self.operationItemActionParameter.type isEqualToString:kNumericParameter]) {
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

#pragma mark - TextViewDelegate
- (BOOL)textViewShouldEndEditing:(BaseTextViewCell *)textViewCell {
    NSString *text = textViewCell.value;
    BOOL valid = [self validTextInput:text];
    
    if (!valid) {
        return NO;
    }
    
    [self handleTextInputForText:text forCustomCell:textViewCell];
    return YES;
}

- (void)textViewIsEditing:(BOOL)isEditing {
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
    
    NSArray *searchResult = [[OperationsStore sharedStore] searchForTitel:searchText inList:_dynamicListDataSourceItems];
    
    _isSearching = YES;
    _filteredItems = [self operationItemActionParameterValuesForList:searchResult];

    [self reloadTableData];
}

#pragma mark - SearchBarDelegate

- (void)searchBarTextDidBeginEditing:(UISearchBar *)searchBar {
    [searchBar setShowsCancelButton:YES animated:YES];
}

- (void)searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)searchText {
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
    BaseCell *cell; 
    
    if ([Common string:identifier isEqualToString:kNumericParameter]
        || [Common string:identifier isEqualToString:kStringParameter]) {
        cell = [[self tableView] dequeueReusableCellWithIdentifier:FormFieldCell.cellIdentifier];
        if (!cell) {
            UINib *nib = [UINib nibWithNibName:FormFieldCell.nibName bundle:nil];
            [[self tableView] registerNib:nib forCellReuseIdentifier:FormFieldCell.cellIdentifier];
            cell = [[self tableView] dequeueReusableCellWithIdentifier:FormFieldCell.cellIdentifier];
        }
        FormFieldCell *ffCell = (FormFieldCell *)cell;
        ffCell.delegate = self;
        ffCell.validationExpressions = self.operationItemActionParameter.validationExpressions;
        if ([Common string:identifier isEqualToString:kNumericParameter]) {
            ffCell.textField.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        }
    } else if ([Common string:identifier isEqualToString:kTextParameter]) {
        cell = [[self tableView] dequeueReusableCellWithIdentifier:TextViewCell.cellIdentifier];
        if (!cell) {
            UINib *nib = [UINib nibWithNibName:TextViewCell.nibName bundle:nil];
            [[self tableView] registerNib:nib forCellReuseIdentifier:TextViewCell.cellIdentifier];
            cell = [[self tableView] dequeueReusableCellWithIdentifier:TextViewCell.cellIdentifier];
        }
        TextViewCell *tvCell = (TextViewCell *)cell;
        tvCell.delegate = self;
        tvCell.validationExpressions = self.operationItemActionParameter.validationExpressions;
    } else if (customCellName.length) {
        cell = [[self tableView] dequeueReusableCellWithIdentifier:customCellName];
    } else {
        cell = [[self tableView] dequeueReusableCellWithIdentifier:identifier];
    }

    if (cell) {
        return cell;
    }
    
    if (customCellName.length) {
        UINib *nib = [UINib nibWithNibName:customCellName bundle:nil];
        [[self tableView] registerNib:nib forCellReuseIdentifier:customCellName];
        cell = [[self tableView] dequeueReusableCellWithIdentifier:customCellName];
        if ([cell isKindOfClass:[BaseFormFieldCell class]]) {
            ((BaseFormFieldCell *) cell).delegate = self;
            ((BaseFormFieldCell *) cell).validationExpressions = self.operationItemActionParameter.validationExpressions;
            ((BaseFormFieldCell *) cell).type = customCellName;
        }
    } else {
        cell = [[BaseCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    
    return cell;
}

- (NSArray *)sourceItems {
//    XLog(@"_isSearching=%@", [Common localizedBoolean:_isSearching]);
    if (_isSearching) {
        return _filteredItems;
    } else {
        return [super sourceItems];
    }
}

- (id)sourceItemAtIndexPath:(NSIndexPath *)indexPath {
//    XLog(@"_isSearching=%@", [Common localizedBoolean:_isSearching]);
    if (_isSearching) {
        return [[self sourceItems] objectAtIndex:indexPath.row];
    } else {
        return [super sourceItemAtIndexPath:indexPath];
    }
}

#pragma mark - TableViewDelegate

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    CGFloat result = tableView.rowHeight;

    if (self.hasNoResults) {
        // NO results, no need to ask (and provocate exceptions ;))
        return result;
    }
    
    // little weired but sadly only the cell should know it's height for sure
    id currentItem  = [self sourceItemAtIndexPath:indexPath];
    if ([currentItem isKindOfClass:[OperationItemActionParameterValue class]]) {
        OperationItemActionParameterValue *paramValue = (OperationItemActionParameterValue *)currentItem;
        if (paramValue.customCellName) {
            Class customClass = NSClassFromString(paramValue.customCellName);
            result = [[customClass performSelector:@selector(cellHeight)] floatValue];
        }
    }
    
    if ([Common string:self.operationItemActionParameter.type isEqualToString:kTextParameter]) {
        result = TextViewCell.rowHeight;
    }
    
    return result;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    NSString *headerText = nil;

    if (section == 0) {
        if ([[self operationItemActionParameter] isManualParameterType]) {
            headerText = [Common localizedStringWithLocalisationPrefix:@"OperationItemActionParameterValuesViewController.titleForHeaderInSection.manualParameterType"];
        } else {
            headerText = [self titleForSectionHeader];
        }
    }

    return headerText;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *messageCell = [self handleMessageCell];
    if (messageCell) {
        return messageCell;
    }

    
    NSString *cellType = [[self operationItemActionParameter] type];
    UITableViewCell *cell;
    OperationItemActionParameterValue *possibleValue;
    
    id currentItem  = [self sourceItemAtIndexPath:indexPath];
    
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
        if (self.operationItemActionParameter.isManualParameterType) {
            BaseCustomCell *cCell = (BaseCustomCell *)cell;
            id content = [[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValue] content];
            [cCell setRawValue:content];
            
            if (!content && [Common string:self.operationItemActionParameter.type isEqualToString:kStringParameter]) {
                FormFieldCell *ffCell = (FormFieldCell *)cell;
               ffCell.textField.placeholder = NOTSET_STRING;
            }
        }
    }
            
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    // we need to post this notification for e.g. custom cells with textfields
    [[NSNotificationCenter defaultCenter] postNotificationName:NOTIFICATION_CELL_SELECTED
                                                        object:tableView
                                                      userInfo:[NSDictionary dictionaryWithObjectsAndKeys:
                                                                indexPath, kSelectedCellIndexPath,
                                                                tableView, kSelectedCellTableView, nil]];
    
    id currentItem  = [self sourceItemAtIndexPath:indexPath];
    
    // "Param as value?"
    if ([currentItem isKindOfClass:[OperationItemActionParameter class]]) {
        OperationItemActionParameter *param = [self.operationItemActionParameter operationItemActionParameterWithValue:(OperationItemActionParameter *) currentItem];
        
        if (!param || param.isDisabled) {
            [tableView deselectRowAtIndexPath:indexPath animated:NO];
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
        [tableView deselectRowAtIndexPath:indexPath animated:NO];
        
        return;
    }

    // default behavior
    OperationItemActionParameterValue *paramValue = currentItem;
    
    // custom cell!
    if (paramValue.customCellName.length) {
        [tableView deselectRowAtIndexPath:indexPath animated:NO];
        return;
    }
    
    // check handling
    NSString *type = [[self operationItemActionParameter] type];
    if ([Common string:type isEqualToString:kDynamicListParameter]) {
        // multi select dynam. list

        // if we don't have any restrictions, we can select all items
        NSInteger count = self.operationItemActionParameter.maxDynamicListValueSelection;
        if (count == 0) {
            count = self.operationItemActionParameter.visiblePossibleValues.count;
        }
        
        [self selectTableViewCellForOperationItemActionParameterValue:paramValue
                                              forMaxiumSelectionCount:count atIndexPath:indexPath];
        
        [self valueChanged];
    } else if (self.operationItemActionParameter.visiblePossibleValues.count) {
        // single select static list (default)
        [self selectTableViewCellForOperationItemActionParameterValue:paramValue
                                              forMaxiumSelectionCount:1 atIndexPath:indexPath];
        
        [self valueChanged];
    }

    [tableView deselectRowAtIndexPath:indexPath animated:NO];
}

@end
