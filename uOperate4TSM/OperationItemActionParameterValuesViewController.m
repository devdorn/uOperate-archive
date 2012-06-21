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

#define kLightBlueColor [UIColor colorWithRed:0.318 green:0.4 blue:0.569 alpha:1.0]
#define kDefaultSection @"DefaultSection"

@implementation OperationItemActionParameterValuesViewController

@synthesize operationItemActionParameter = _operationItemActionParameter;
@synthesize delegate = _delegate;
@synthesize selectedItems = _selectedItems;

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super initWithStyle:UITableViewStyleGrouped];
    if (self) {
        [self setOperationItemActionParameter:operationItemActionParameter];
        [self setTitle:[[self operationItemActionParameter] name]];
        _hasDefaultValue =  ([[self operationItemActionParameter] operationItemActionParameterDefaultValue] != nil);
        _isRequired = [[self operationItemActionParameter] isRequired];
        _hasDefaultSection = !_isRequired;
    }
    return self;
}

- (void)valueChanged {
    if ([self delegate]
        && [[self delegate] conformsToProtocol:@protocol(OperationItemActionParameterValuesViewControllerDelegate)]) {
        [[self delegate] operationItemActionParameterValuesViewController:self didChangeOperationItemActionParameter:[self operationItemActionParameter]];
    }
}

- (NSMutableArray *)selectedItems {
    if (!_selectedItems) {
        _selectedItems = [[NSMutableArray alloc] init];
    }
    return _selectedItems;
}

- (void)setSelectedItem:(NSIndexPath *)selectedItem {
    if (![self selectedItems]) {
        [self setSelectedItems:[NSMutableArray arrayWithObject:selectedItem]];
    } else {
        [[self selectedItems] removeAllObjects];
        [[self selectedItems] addObject:selectedItem];
    }
}

- (NSIndexPath *)selectedItem {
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
    [self deselectCell:[[self tableView] cellForRowAtIndexPath:[self selectedItem]]];
    [self selectCell:[[self tableView] cellForRowAtIndexPath:indexPath]];
    [self setSelectedItem:indexPath];
}


- (BOOL)showDefaultSectionAtIndexPath:(NSIndexPath *)indexPath {
    return (_hasDefaultSection && indexPath.section == 0);
}

- (UITableViewCell*)dequeueReusableCellWithIdentifier:(NSString*)identifier {
    UITableViewCell *cell = [[self tableView] dequeueReusableCellWithIdentifier:identifier];
    
    if (cell) {
        return cell;
    }
    
    if ([identifier isEqualToString:kDefaultSection]) {
   		cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
        cell.textLabel.text = NSLocalizedString(@"not set", @"Default value if not required");
    }
    
    if ([identifier isEqualToString:kStaticParameterList]
        || [identifier isEqualToString:kDynamicParameterList]) {
		cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
	}
    
    if ([identifier isEqualToString:kNumericParameter]) {
        // TBD: Special Numeric Value Cell!
//        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
//        cell = [[[NSBundle mainBundle] loadNibNamed:@"NumericSelectViewCell" 
//                                                  owner:self 
//                                                options:nil] objectAtIndex:0];
        // Load the NIB files
        UINib *nib = [UINib nibWithNibName:@"NumericSelectViewCell" bundle:nil];
        
        // Register this NIB which contains the cell
        [[self tableView] registerNib:nib forCellReuseIdentifier:kNumericParameter];

        cell = [[self tableView] dequeueReusableCellWithIdentifier:identifier];
//        NumericSelectViewCell *numCell = (NumericSelectViewCell *)cell;
//        [[numCell numericPicker] setDelegate:self];
//        [[numCell numericPicker] setDataSource:self];
    }
    
    return cell;
}

#pragma mark - TableViewDelegate

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
     OperationItemActionParameterValue *paramValue = [[self operationItemActionParameter] operationItemActionParameterValueAtIndex:indexPath.row];
    
    if ([[paramValue type] isEqualToString:kNumericParameter] 
        && ![self showDefaultSectionAtIndexPath:indexPath]) {
        return 216.0f;
	}
	return tableView.rowHeight;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    NSString *headerText = nil;

    if (_hasDefaultSection && section == 0) {
        headerText = NSLocalizedString(@"Default", @"Default (eg. in TableHeader)");
    } else {
        if ([[[self operationItemActionParameter] type] isEqualToString:kNumericParameter]) {
            headerText = NSLocalizedString(@"Value", @"Value (eg. in TableHeader)");    
        } else {
            headerText = NSLocalizedString(@"Possible Values", @"Possible Values in OperationItemActionParameterValuesViewController");
        }
    }
    return headerText;
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
    NSString *footerText = nil;

    if (_hasDefaultSection && section == 0) {
        footerText = @"By selecting no set, the parameter will be ignored within the command to be executed.";
    } else {
        footerText = [NSString stringWithFormat:@"Parameter %@ as used", [[self operationItemActionParameter] name]];
    }
    
    return footerText;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return  (_hasDefaultSection ? 2 : 1);
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (_hasDefaultSection && section == 0) {
        return 1;
    } else {
        return [[[self operationItemActionParameter] possibleValues] count];
    }
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {

    BOOL showDefaultSection = [self showDefaultSectionAtIndexPath:indexPath];
    NSString *cellType = [[self operationItemActionParameter] type];
    
    UITableViewCell *cell = [self dequeueReusableCellWithIdentifier:((showDefaultSection) 
                                                                     ? kDefaultSection
                                                                     : cellType)];

    // Parameter
    OperationItemActionParameterValue *paramValue = [[self operationItemActionParameter] operationItemActionParameterValueAtIndex:indexPath.row];

    // default section?
    if (showDefaultSection) {
        // Default (nil) Value select
        if (![[self operationItemActionParameter] parameterValue]) {
            [self setSelectedItem:indexPath];
        }
    } else {
        if ([cellType isEqualToString:kStaticParameterList]) {
            cell.textLabel.text = [paramValue value];
            if (_isRequired && [paramValue isDefaultValue]) {
                // TBD Underline!
                // it's not easy!!
                cell.textLabel.text = [cell.textLabel.text stringByAppendingString:@"*"];
            } else {
                // reset underline
            }
            if ([paramValue isEqual:[[self operationItemActionParameter] parameterValue]] ) {
                [self setSelectedItem:indexPath];    
            }
        }
        
        if ([cellType isEqualToString:kDynamicParameterList]) {
            cell.textLabel.text = [paramValue value];
            if ([[[self operationItemActionParameter] parameterValues] indexOfObject:paramValue] 
                < [[[self operationItemActionParameter] parameterValues] count]) {
                [[self selectedItems] addObject:indexPath];    
            }
        }
        
        if ([cellType isEqualToString:kNumericParameter]) {
            //NumericSelectViewCell *numCell = (NumericSelectViewCell *)cell;
            // TBD!
        }

    }
    
    if ([[self selectedItems] indexOfObject:indexPath] < [[self selectedItems] count]) {
        [self selectCell:cell];
    } else {
        [self deselectCell:cell];
    }
        
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionParameterValue *paramValue = [[self operationItemActionParameter] operationItemActionParameterValueAtIndex:indexPath.row];

    // uncheck > back to default (if any)
    if ([[self selectedItems] indexOfObject:indexPath] < [[self selectedItems] count]) {
        if ([paramValue isRequired] || [paramValue isDefaultValue]) {
            // do nothing
            return;
        } else {
            // find default value cell and check it
            if (_hasDefaultSection) {
                NSIndexPath *path = [NSIndexPath indexPathForRow:0 inSection:0]; 
                [self selectCellAtIndexPath:path];
                [[self tableView] deselectRowAtIndexPath:indexPath animated:YES];
                [[self operationItemActionParameter] setParameterValue:nil];
                [self valueChanged];
                return;
            } else {
                if (_isRequired && [[self selectedItems] count] > 1) {
                    [[self selectedItems] removeObject:indexPath];
                    [self deselectCell:[tableView cellForRowAtIndexPath:indexPath]];
                    [[self tableView] deselectRowAtIndexPath:indexPath animated:YES];
                    [[[self operationItemActionParameter] parameterValues] removeObject:paramValue];
                    [self valueChanged];
                    return;
                }
            }
        }
    }
    

    if ([[paramValue type] isEqualToString:kStaticParameterList]) {
        [self selectCellAtIndexPath:indexPath];
        [[self operationItemActionParameter] setParameterValue:paramValue];
        [self valueChanged];
    } else if ([[paramValue type] isEqualToString:kDynamicParameterList]) {
        if ([[[self operationItemActionParameter] parameterValues] indexOfObject:paramValue] == INT_MAX) {
            [[self selectedItems] addObject:indexPath];
            [[[self operationItemActionParameter] parameterValues] addObject:paramValue];
            [self selectCell:[tableView cellForRowAtIndexPath:indexPath]];
            [self valueChanged];
        }
    }
    
   [tableView deselectRowAtIndexPath:indexPath animated:YES];
}


@end
