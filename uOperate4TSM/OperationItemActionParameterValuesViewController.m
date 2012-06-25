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
    }
    return self;
}

- (void)viewDidLoad {
    self.sectionInfoTitleLabel.text = [NSString stringWithFormat:@"Parameter %@ as used", 
                                       [[self operationItemActionParameter] name]];
    self.sectionInfoContent = @"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec id metus purus, ut volutpat mauris. Duis ac diam mauris. Aliquam molestie metus quis ante lacinia feugiat ultrices lorem facilisis. Cras porttitor odio vitae justo varius tristique. Cras convallis nibh ut eros luctus sit amet feugiat odio congue. Suspendisse fringilla, arcu et vehicula fringilla, mauris risus ultrices nulla, ut pellentesque urna odio a nisl. Nulla nec sem sit amet arcu congue fermentum vitae a elit. Sed et orci nisl, venenatis elementum mi. Morbi ullamcorper, nunc eget venenatis hendrerit, velit felis pulvinar sapien, non tristique est nibh id orci. Morbi non elit et sapien luctus mollis. Proin ac quam at urna eleifend lacinia. Proin ornare nunc non enim rhoncus tempor. Aliquam elit mauris, vestibulum vel sollicitudin a, ornare sit amet arcu. Cras sit amet tortor id massa pulvinar blandit vel sed augue. Aenean pellentesque felis ac sapien hendrerit sagittis.";
}

- (void)viewDidDisappear:(BOOL)animated {
	[super viewDidDisappear:animated];
    [[self view] endEditing:YES];
}

- (void)valueChanged {
    if ([self delegate]
        && [[self delegate] conformsToProtocol:@protocol(OperationItemActionParameterValuesViewControllerDelegate)]) {
        [[self delegate] operationItemActionParameterValuesViewController:self didChangeOperationItemActionParameter:[self operationItemActionParameter]];
    }
}


#pragma mark - UITextFieldDelegate Functions

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    XLog(@"%@", NSStringFromSelector(_cmd));    
    NSString *type = [[self operationItemActionParameter] type];
    if ([type isEqualToString:kNumericParameter]) {
        OperationItemActionParameterValue *paramVal = [[self operationItemActionParameter] parameterValue];
        NSNumber *oldVal = [paramVal value]; 
        NSNumber *newVal = [NumericSelectViewCell numberWithString:[textField text]];
        if (![newVal isEqualToNumber:oldVal]) {
            [paramVal setValue:newVal];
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
        UITextField *textField = [(NumericSelectViewCell *)cell numericTextField];
        [textField setDelegate:self];
        [textField becomeFirstResponder];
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
    OperationItemActionParameterValue *possibleValue = [[self operationItemActionParameter] operationItemActionParameterValueAtIndex:indexPath.row];


    if ([cellType isEqualToString:kNumericParameter]) {
        NumericSelectViewCell *numCell = (NumericSelectViewCell *)cell;
       [numCell setValue:[[[self operationItemActionParameter] parameterValue] value]];
    }

    if ([cellType isEqualToString:kStaticParameterList]) {
        cell.textLabel.text = [possibleValue value];
        if ([possibleValue isDefaultValue]) {
            // TBD Underline!
            // it's not easy!!
            cell.textLabel.text = [cell.textLabel.text stringByAppendingString:@"*"];
        } else {
            // reset underline
        }
        // cell has current value?
        if ([possibleValue isEqual:[[self operationItemActionParameter] parameterValue]] ) {
            [self setSelectedItem:indexPath];    
        }
    }
    
    if ([cellType isEqualToString:kDynamicParameterList]) {
        cell.textLabel.text = [possibleValue value];
        // cell has current value?
        if ([[[self operationItemActionParameter] parameterValues] indexOfObject:possibleValue] 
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

- (void)dealloc {
    self.delegate = nil;
}

@end
