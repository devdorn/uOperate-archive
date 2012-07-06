//
//  OperationItemActionParameterValuesViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 20.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParameterValuesViewController.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "OperationsStore.h"
#import "Server.h"

#define kEmptyResult @"EmptyResult"
#define kFormFieldTableViewIdentifier @"FormFieldTableViewCell"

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
    if ([self.operationItemActionParameter.type isEqualToString:kDynamicParameterList]) {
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
    
    OperationItemActionParameter *param = [self operationItemActionParameter];

    self.sectionInfoTitleLabel.text = [NSString stringWithFormat:
                                       NSLocalizedString(@"Parameter %@ as used", @"Header Infosection in ActionParameterValues Dialog"), 
                                       [param name]];

    [self setInfoContent];
}

- (void)viewDidDisappear:(BOOL)animated {
	[super viewDidDisappear:animated];
    [[self view] endEditing:YES];
}

- (void)setInfoContent {
    OperationItemActionParameter *param = [self operationItemActionParameter];

    NSString *text;
    if (param.executionCommand) {
        text = param.executionCommand;
    }else {
        if (param.isRequired) {
            text = NSLocalizedString(@"required parameter, please specify the value.", @"Infosection in ActionParameterValues Dialog");
        } else {
            text = NSLocalizedString(@"not used (see documentation for default value).", @"Infosection in ActionParameterValues Dialog");
        }
    }
    
    self.sectionInfoContent = text;
}

- (void)valueChanged {
    if ([self delegate]
        && [[self delegate] conformsToProtocol:@protocol(OperationItemActionParameterValuesViewControllerDelegate)]) {
        [[self delegate] operationItemActionParameterValuesViewController:self 
                                    didChangeOperationItemActionParameter:[self operationItemActionParameter]];
        [self setInfoContent];
    }
}

- (NSMutableArray *)operationItemActionParameterValuesForList:(NSArray *)list {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    
    for (id<BaseUOperateModel> item in list) {
        OperationItemActionParameterValue *value = [[OperationItemActionParameterValue alloc] initWithType:self.operationItemActionParameter.type content:[item title] andOperationItemActionParameter:self.operationItemActionParameter];
        
        [result addObject:value];
    }
    return result;
}

#pragma mark - NumericCellDelegate
- (BOOL)formFieldShouldReturnWithText:(NSString *)text {
//    XLog();
    
    OperationItemActionParameterValue *paramVal = self.operationItemActionParameter.parameterValue;

    if (!paramVal) { 
        paramVal = [[OperationItemActionParameterValue alloc] initWithType:self.operationItemActionParameter.type content:text andOperationItemActionParameter:self.operationItemActionParameter];
        self.operationItemActionParameter.parameterValue = paramVal;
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
    //[[self navigationController] popViewControllerAnimated:YES];
    return YES;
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
    return [[self selectedItems]objectAtIndex:0];
}

- (void)selectCell:(UITableViewCell *)cell {
	[cell setAccessoryType:UITableViewCellAccessoryCheckmark];
	[[cell textLabel] setTextColor:SELECTED_CELL_LABEL_COLOR];
}

- (void)deselectCell:(UITableViewCell *)cell {
	[cell setAccessoryType:UITableViewCellAccessoryNone];
	[[cell textLabel] setTextColor:[UIColor darkTextColor]];
}

- (void)selectCellAtIndexPath:(NSIndexPath *)indexPath {
    NSIndexPath *oldPath = [NSIndexPath indexPathForRow:
                            [[self dataSourceItems] indexOfObject:[self selectedItem]] inSection:0];
    
    [self deselectCell:[[self tableView] cellForRowAtIndexPath:oldPath]];
    [self selectCell:[[self tableView] cellForRowAtIndexPath:indexPath]];
    [self setSelectedItem:[self dataSourceItemAtIndexPath:indexPath]];
}

- (UITableViewCell*)dequeueReusableCellWithIdentifier:(NSString *)identifier {
    UITableViewCell *cell; 
    
    if ([identifier isEqualToString:kNumericParameter]
        || [identifier isEqualToString:kStringParameter]) {
        cell = [[self tableView] dequeueReusableCellWithIdentifier:kFormFieldTableViewIdentifier];
        if (!cell) {
            UINib *nib = [UINib nibWithNibName:@"FormFieldTableViewCell" bundle:nil];
            [[self tableView] registerNib:nib forCellReuseIdentifier:kFormFieldTableViewIdentifier];
            cell = [[self tableView] dequeueReusableCellWithIdentifier:kFormFieldTableViewIdentifier];
        }
        FormFieldTableViewCell *ffCell = (FormFieldTableViewCell *)cell;
        ffCell.delegate = self;
        ffCell.validationExpression = self.operationItemActionParameter.validationExpression;
        if ([identifier isEqualToString:kNumericParameter]) {
            ffCell.textField.keyboardType = UIKeyboardTypeNumberPad;
        }
    } else {
        cell = [[self tableView] dequeueReusableCellWithIdentifier:identifier];
    }

    if (cell) {
        return cell;
    }
    
    if ([identifier isEqualToString:kEmptyResult]) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
        cell.textLabel.text = NSLocalizedString(@"nothing found", @"in tablecell");
    } else {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    
    return cell;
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

- (NSArray *)dataSourceItems {
    if (_isSearching) {
        return _filteredItems;
    } else {
        return [[self operationItemActionParameter] validPossibleValues];
    }
}

- (OperationItemActionParameterValue *)dataSourceItemAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionParameterValue *paramValue;

    if (_isSearching) {
        paramValue = [[self dataSourceItems] objectAtIndex:indexPath.row];
    } else {
        paramValue = [[self operationItemActionParameter] operationItemActionParameterValidValueAtIndex:indexPath.row];        
    }
    
    return paramValue;
}

#pragma mark - TableViewDelegate

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    NSString *headerText = nil;

    if ([[[self operationItemActionParameter] type] isEqualToString:kNumericParameter]
        ||
        [[[self operationItemActionParameter] type] isEqualToString:kStringParameter] ) {
        headerText = NSLocalizedString(@"Value", @"Value (eg. in TableHeader)");    
    } else {
        headerText = NSLocalizedString(@"Possible Values", @"Possible Values in OperationItemActionParameterValuesViewController");
    }

    return headerText;
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
    NSString *description = [[self operationItemActionParameter] description];
    if (!description.length && !self.operationItemActionParameter.isRequired) {
        description = NSLocalizedString(@"By de-selecting all values, the parameter will be ignored within the command to be executed.", @"Default Description for optional ParameterValues"); 
    }
    
    return description; 
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if ([[[self operationItemActionParameter] type] isEqualToString:kNumericParameter]
        || 
        [[[self operationItemActionParameter] type] isEqualToString:kStringParameter]) {
        return 1;
    }
    
    NSInteger count = [[self dataSourceItems] count];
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
        return [self dequeueReusableCellWithIdentifier:kEmptyResult];
    }
    
    NSString *cellType = [[self operationItemActionParameter] type];
    UITableViewCell *cell = [self dequeueReusableCellWithIdentifier:cellType];
    
    OperationItemActionParameterValue *possibleValue = [self dataSourceItemAtIndexPath:indexPath];

    if ([cellType isEqualToString:kNumericParameter]
        || [cellType isEqualToString:kStringParameter]) {
        FormFieldTableViewCell *ffCell = (FormFieldTableViewCell *)cell;
       [ffCell setValue:[[[self operationItemActionParameter] parameterValue] content]];
    }

    if ([cellType isEqualToString:kStaticParameterList]) {
        cell.textLabel.text = [possibleValue content];
        if ([possibleValue isDefaultValue] && [possibleValue isRequired]) {
            // TBD Underline!
            // it's not easy!!
            cell.textLabel.text = [cell.textLabel.text stringByAppendingString:@"*"];
        } 
        // cell has current value?
        if ([possibleValue isEqual:[[self operationItemActionParameter] parameterValue]]) {
            [self setSelectedItem:possibleValue];    
        }
    }
    
    if ([cellType isEqualToString:kDynamicParameterList]) {
        cell.textLabel.text = [possibleValue content];
        // cell has current value?
        if ([[[self operationItemActionParameter] parameterValues] indexOfObject:possibleValue] 
            < [[[self operationItemActionParameter] parameterValues] count]) {
            [[self selectedItems] addObject:possibleValue];    
        }
    }
    
    if ([[self selectedItems] indexOfObject:possibleValue] < [[self selectedItems] count]) {
        [self selectCell:cell];
    } else {
        [self deselectCell:cell];
    }
        
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
   
    if (_hasNoResults) {
        [tableView deselectRowAtIndexPath:indexPath animated:NO];
        return;
    }
    
    OperationItemActionParameterValue *paramValue = [self dataSourceItemAtIndexPath:indexPath]; 
    
    BOOL isRequired = [[self operationItemActionParameter] isRequired];
    NSString *type = [[self operationItemActionParameter] type];
    
    // uncheck handling
    if ([[self selectedItems] indexOfObject:paramValue] < [[self selectedItems] count]) {
        // is already selected, don't deselect to 0
        if (!(isRequired && [[self selectedItems] count] < 2)) {
            [[self selectedItems] removeObject:paramValue];
            [[[self operationItemActionParameter] parameterValues] removeObject:paramValue];
            [self deselectCell:[tableView cellForRowAtIndexPath:indexPath]];
            [self valueChanged];
        }
        [tableView deselectRowAtIndexPath:indexPath animated:YES];
        return;
    }
    
    // check handling
    if ([type isEqualToString:kStaticParameterList]) {
        // single select
        [self selectCellAtIndexPath:indexPath];
        [[self operationItemActionParameter] setParameterValue:paramValue];
        [self valueChanged];
    } else if ([type isEqualToString:kDynamicParameterList]) {
        [[self selectedItems] addObject:paramValue];
        [[[self operationItemActionParameter] parameterValues] addObject:paramValue];
        [self selectCell:[tableView cellForRowAtIndexPath:indexPath]];
        [self valueChanged];
    }
    
   [tableView deselectRowAtIndexPath:indexPath animated:YES];
}


- (void)dealloc {
    self.delegate = nil;
}

@end
