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

@implementation OperationItemActionParameterValuesViewController

@synthesize operationItemActionParameter = _operationItemActionParameter;
@synthesize delegate = _delegate;
@synthesize selectedItems = _selectedItems;

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super initWithStyle:UITableViewStyleGrouped];
    if (self) {
        [self setOperationItemActionParameter:operationItemActionParameter];
        [self setTitle:[[self operationItemActionParameter] name]];
        _isRequired = [[self operationItemActionParameter] isRequired];
    }
    return self;
}

- (void)valueChanged {
    if ([self delegate]
        && [[self delegate] conformsToProtocol:@protocol(OperationItemActionParameterValuesViewControllerDelegate)]) {
        [[self delegate] operationItemActionParameterValuesViewController:self didChangeOperationItemActionParameter:[self operationItemActionParameter]];
    }
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    XLog(@"%@", NSStringFromSelector(_cmd));    
//    [textField resignFirstResponder];
    [[self view] endEditing:YES];
    return NO;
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


- (UITableViewCell*)dequeueReusableCellWithIdentifier:(NSString*)identifier {
    UITableViewCell *cell = [[self tableView] dequeueReusableCellWithIdentifier:identifier];
    
    if (cell) {
        return cell;
    }
    
    if ([identifier isEqualToString:kStaticParameterList]
        || [identifier isEqualToString:kDynamicParameterList]) {
		cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
	}
    
    if ([identifier isEqualToString:kNumericParameter]) {
        UINib *nib = [UINib nibWithNibName:@"NumericSelectViewCell" bundle:nil];
        [[self tableView] registerNib:nib forCellReuseIdentifier:kNumericParameter];
        cell = [[self tableView] dequeueReusableCellWithIdentifier:identifier];
        [[(NumericSelectViewCell *)cell numericTextField] setDelegate:self];
    }
    
    return cell;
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
    return [NSString stringWithFormat:@"Parameter %@ as used", 
                            [[self operationItemActionParameter] name]];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if ([[self operationItemActionParameter] type] == kNumericParameter) {
        return 1;
    }
    return [[[self operationItemActionParameter] possibleValues] count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {

    NSString *cellType = [[self operationItemActionParameter] type];
    UITableViewCell *cell = [self dequeueReusableCellWithIdentifier:cellType];

    // Parameter
    OperationItemActionParameterValue *parameterValue = [[self operationItemActionParameter] operationItemActionParameterValueAtIndex:indexPath.row];

    if (!parameterValue) {
        if ([cellType isEqualToString:kNumericParameter]) {
            NumericSelectViewCell *numCell = (NumericSelectViewCell *)cell;
            // cell has current value?
            if ([parameterValue isEqual:[[self operationItemActionParameter] parameterValue]] ) {
                [self setSelectedItem:indexPath];    
                [numCell setValue:[parameterValue value]];
            }
        }
        return cell;
    }
    
    if ([cellType isEqualToString:kStaticParameterList]) {
        cell.textLabel.text = [parameterValue value];
        if ([parameterValue isDefaultValue]) {
            // TBD Underline!
            // it's not easy!!
            cell.textLabel.text = [cell.textLabel.text stringByAppendingString:@"*"];
        } else {
            // reset underline
        }
        // cell has current value?
        if ([parameterValue isEqual:[[self operationItemActionParameter] parameterValue]] ) {
            [self setSelectedItem:indexPath];    
        }
    }
    
    if ([cellType isEqualToString:kDynamicParameterList]) {
        cell.textLabel.text = [parameterValue value];
        // cell has current value?
        if ([[[self operationItemActionParameter] parameterValues] indexOfObject:parameterValue] 
            < [[[self operationItemActionParameter] parameterValues] count]) {
            [[self selectedItems] addObject:indexPath];    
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

    BOOL isRequired = [[self operationItemActionParameter] isRequired];
    NSString *type = [[self operationItemActionParameter] type];
    
    // uncheck handling
    if ([[self selectedItems] indexOfObject:indexPath] < [[self selectedItems] count]) {
        // is already selected, don't deselct to 0
        if (!(isRequired && [[self selectedItems] count] < 2)) {
            [[self selectedItems] removeObject:indexPath];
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
        [[self selectedItems] addObject:indexPath];
        [[[self operationItemActionParameter] parameterValues] addObject:paramValue];
        [self selectCell:[tableView cellForRowAtIndexPath:indexPath]];
        [self valueChanged];
    }
    
   [tableView deselectRowAtIndexPath:indexPath animated:YES];
}


@end
