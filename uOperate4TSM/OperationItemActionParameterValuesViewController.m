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
#import "NumericSelectViewCell.h"
#import "OperationsStore.h"
#import "Server.h"

#define kLightBlueColor [UIColor colorWithRed:0.318 green:0.4 blue:0.569 alpha:1.0]
#define kEmptyResult @"EmptyResult"

@implementation OperationItemActionParameterValuesViewController

@synthesize operationItemActionParameter = _operationItemActionParameter;
@synthesize delegate = _delegate;
@synthesize selectedItems = _selectedItems;

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super initWithStyle:UITableViewStyleGrouped];
    if (self) {
        [self setOperationItemActionParameter:operationItemActionParameter];
        [self setTitle:[[self operationItemActionParameter] name]];
    }
    return self;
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
    
    NSString *text = (param && param.executionCommand) 
    ?  param.executionCommand
    :  NSLocalizedString(@"not used (see documentation for default value)", @"Infosection in ActionParameterValues Dialog");
    
    self.sectionInfoContent = text;
}

- (void)viewDidDisappear:(BOOL)animated {
	[super viewDidDisappear:animated];
    [[self view] endEditing:YES];
}

- (void)valueChanged {
    if ([self delegate]
        && [[self delegate] conformsToProtocol:@protocol(OperationItemActionParameterValuesViewControllerDelegate)]) {
        [[self delegate] operationItemActionParameterValuesViewController:self 
                                    didChangeOperationItemActionParameter:[self operationItemActionParameter]];
        OperationItemActionParameter *param = [self operationItemActionParameter];
        self.sectionInfoContent = param.executionCommand;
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

#pragma mark - UITextFieldDelegate Functions

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    XLog(@"%@", NSStringFromSelector(_cmd));    
    NSString *type = [[self operationItemActionParameter] type];
    if ([type isEqualToString:kNumericParameter]) {
        OperationItemActionParameterValue *paramVal = [[self operationItemActionParameter] parameterValue];
        NSNumber *oldVal = [paramVal content]; 
        NSNumber *newVal = [NumericSelectViewCell numberWithString:[textField text]];
        if (![newVal isEqualToNumber:oldVal]) {
            [paramVal setContent:newVal];
            [self valueChanged];            
        }
        [[self view] endEditing:YES];
        [[self navigationController] popViewControllerAnimated:YES];
        return YES;
    }

    return NO;
}

// http://stackoverflow.com/questions/9344159/validate-numeric-input-to-uitextfield-as-the-user-enters-input
- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    NSString *type = [[self operationItemActionParameter] type];
    if ([type isEqualToString:kNumericParameter]) {
        NSString *newString = [textField.text stringByReplacingCharactersInRange:range withString:string];
        NSString *expression = @"^([0-9]+)?$";
        NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:expression 
                                                                               options:NSRegularExpressionCaseInsensitive 
                                                                                 error:nil];
        NSUInteger numberOfMatches = [regex numberOfMatchesInString:newString
                                                            options:0
                                                              range:NSMakeRange(0, [newString length])];        
        if (numberOfMatches == 0)
            return NO;        
    }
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
	[[cell textLabel] setTextColor:kLightBlueColor];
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

- (UITableViewCell*)dequeueReusableCellWithIdentifier:(NSString*)identifier {
    UITableViewCell *cell = [[self tableView] dequeueReusableCellWithIdentifier:identifier];
    
    if (cell) {
        return cell;
    }
    
    if ([identifier isEqualToString:kEmptyResult]) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
        cell.textLabel.text = NSLocalizedString(@"nothing found", @"in tablecell");
    }
    
    if ([identifier isEqualToString:kStaticParameterList]
        || [identifier isEqualToString:kDynamicParameterList]) {
		cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
	}
    
    if ([identifier isEqualToString:kNumericParameter]) {
        UINib *nib = [UINib nibWithNibName:@"NumericSelectViewCell" bundle:nil];
        [[self tableView] registerNib:nib forCellReuseIdentifier:kNumericParameter];
        cell = [[self tableView] dequeueReusableCellWithIdentifier:identifier];
        UITextField *textField = [(NumericSelectViewCell *)cell numericTextField];
        [textField setDelegate:self];
        [textField becomeFirstResponder];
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

    if ([[[self operationItemActionParameter] type] isEqualToString:kNumericParameter]) {
        headerText = NSLocalizedString(@"Value", @"Value (eg. in TableHeader)");    
    } else {
        headerText = NSLocalizedString(@"Possible Values", @"Possible Values in OperationItemActionParameterValuesViewController");
    }

    return headerText;
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
    return [[self operationItemActionParameter] description]; 
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if ([[self operationItemActionParameter] type] == kNumericParameter) {
        return 1;
    }
    
    NSInteger count = [[self dataSourceItems] count];
    if (count == 0) {
        count = 1;
        _hasNoResults = YES;
    }else {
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

    // Parameter
    OperationItemActionParameterValue *possibleValue = [self dataSourceItemAtIndexPath:indexPath];

    if ([cellType isEqualToString:kNumericParameter]) {
        NumericSelectViewCell *numCell = (NumericSelectViewCell *)cell;
       [numCell setValue:[[[self operationItemActionParameter] parameterValue] content]];
    }

    if ([cellType isEqualToString:kStaticParameterList]) {
        cell.textLabel.text = [possibleValue content];
        if ([possibleValue isDefaultValue]) {
            // TBD Underline!
            // it's not easy!!
            cell.textLabel.text = [cell.textLabel.text stringByAppendingString:@"*"];
        } else {
            // reset underline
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
