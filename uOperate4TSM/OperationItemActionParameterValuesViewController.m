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

#define kGrayColor [UIColor colorWithRed:0.318 green:0.4 blue:0.569 alpha:1.0]

@implementation OperationItemActionParameterValuesViewController

@synthesize operationItemActionParameter = _operationItemActionParameter;
@synthesize checkedItem = _checkedItem;
@synthesize delegate = _delegate;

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

- (void)selectCell:(UITableViewCell *)cell {
	[cell setAccessoryType:UITableViewCellAccessoryCheckmark];
	[[cell textLabel] setTextColor:kGrayColor];
}

- (void)deselectCell:(UITableViewCell *)cell {
	[cell setAccessoryType:UITableViewCellAccessoryNone];
	[[cell textLabel] setTextColor:[UIColor darkTextColor]];
}

- (UITableViewCell*)dequeueReusableCellWithIdentifier:(NSString*)identifier {
    UITableViewCell *cell = [[self tableView] dequeueReusableCellWithIdentifier:identifier];
    
    if (cell) {
        return cell;
    }
    
    if ([identifier isEqualToString:kStaticParameterListWithDefault]) {
		cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
	}
    
    return cell;
}

- (void)selectCellAtIndexPath:(NSIndexPath *)indexPath {
    [[self tableView] deselectRowAtIndexPath:indexPath animated:YES];
    [self deselectCell:[[self tableView] cellForRowAtIndexPath:[self checkedItem]]];
    [self selectCell:[[self tableView] cellForRowAtIndexPath:indexPath]];
    [self setCheckedItem:indexPath];
}

#pragma mark - TableViewDelegate

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    NSString *headerText = nil;

    if (_hasDefaultSection && section == 0) {
        headerText = NSLocalizedString(@"Default", @"Default (eg. in TableHeader)");
    } else {
        headerText = NSLocalizedString(@"Possible Values", @"Possible Values in OperationItemActionParameterValuesViewController");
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
    // Parameter
    OperationItemActionParameterValue *paramValue = [[self operationItemActionParameter] operationItemActionParameterValueAtIndex:indexPath.row];
   
    NSString *cellType = [paramValue type];
    UITableViewCell *cell = [self dequeueReusableCellWithIdentifier:cellType];

    // default section?
    if (_hasDefaultSection && indexPath.section == 0) {
        cell.textLabel.text = NSLocalizedString(@"not set", @"Default value if not required");
        // Default (nil) Value select
        if (![[self operationItemActionParameter] parameterValue]) {
            [self setCheckedItem:indexPath];
        }
    } else {
        if ([cellType isEqualToString:kStaticParameterListWithDefault]) {
            cell.textLabel.text = [paramValue value];
            if (_isRequired) {
                // TBD Underline!
                // it's not easy!!
            }
            if ([paramValue isEqual:[[self operationItemActionParameter] parameterValue]] ) {
                [self setCheckedItem:indexPath];    
            }
        }
    }
    
    if ([indexPath isEqual:[self checkedItem]]) {
        [self selectCell:cell];
    } else {
        [self deselectCell:cell];
    }
        
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {

    OperationItemActionParameterValue *paramValue = [[self operationItemActionParameter] operationItemActionParameterValueAtIndex:indexPath.row];

    if (![paramValue isEqual:[[self operationItemActionParameter] parameterValue]]) {
        [[self operationItemActionParameter] setParameterValue:paramValue];
        [self valueChanged];
    }

    // uncheck > back to default (if any)
    if ([indexPath isEqual:[self checkedItem]]) {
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
            }
        }
    }

    [self selectCellAtIndexPath:indexPath];
}


@end
