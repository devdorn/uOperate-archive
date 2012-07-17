//
//  CheckInLibVolumeSearchViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "CheckInLibVolumeSearchViewController.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterComplexValue.h"

#define kYes @"Yes"
#define kNo @"No"
#define kBulk @"Bulk"

@implementation CheckInLibVolumeSearchViewController
@synthesize volumesView = _volumesView;

// TODO: Tastatur überdeckt Eingabe Feld beim iPhone!!

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super initWithOperationItemActionParameter:operationItemActionParameter];
    if (self) {
    }
    return self;
}

- (void)loadView {
    [super loadView];
    
    BOOL isModalInFormSheet = self.navigationController.modalPresentationStyle == UIModalPresentationFormSheet;
    CGFloat margin = 10.0f;
    
    if (isModalInFormSheet) {
        margin = 30.0f;
    }

    CGFloat tableHeight = 240.0f;
    if (!Common.isIPad) {
        tableHeight = 250.0f;
    }

    CGRect tableFrame = CGRectMake(0, 0, self.contentView.frame.size.width, tableHeight);
    self.tableView.frame = tableFrame;

    CGRect volumesFrame = CGRectMake(margin, tableFrame.size.height, 
                                     self.contentView.frame.size.width - margin * 2, 
                                     volRangeAndVolListViewHeight);

    self.volumesView = [[VolRangeAndVolListView alloc] initWithFrame:volumesFrame];
    self.volumesView.delegate = self;
    
    [self.contentView addSubview:self.volumesView];
    self.contentView.contentSize = CGSizeMake(self.contentView.frame.size.width, self.volumesView.frame.origin.y + volumesFrame.size.height);
}

- (BOOL)VolRangeAndVolListView:(VolRangeAndVolListView *)volRangeAndVolListView 
          shouldReturnWithText:(NSString *)text {
    
    if (self.selectedItem) {
        [self setCurrentValueWithPossibleValue:self.selectedItem];
        [self.view endEditing:YES];
        return YES;
    }
    
    // validation?

    return NO;
}

- (OperationItemActionParameterValue *)preparedOperationItemActionValueWithContent:(NSString *)content {
    return [[OperationItemActionParameterValue alloc] initWithType:self.operationItemActionParameter.type content:content andOperationItemActionParameter:self.operationItemActionParameter];
}

- (NSArray *)dataSourceItems {
    return [NSArray arrayWithObjects:
            [self preparedOperationItemActionValueWithContent:kYes],
            [self preparedOperationItemActionValueWithContent:kNo],
            [self preparedOperationItemActionValueWithContent:kBulk],
            nil];
}

- (void)setCurrentValueWithPossibleValue:(OperationItemActionParameterValue *)possibleValue {
    // create a new container for our formatted value
    OperationItemActionParameterValue *paramValue = [[OperationItemActionParameterValue alloc] initWithType:possibleValue.type content:possibleValue.content andOperationItemActionParameter:possibleValue.operationItemActionParameter];
    
    // format string to special format. We need to save more then one value here
    if (([possibleValue.content isEqualToString:kYes] || [possibleValue.content isEqualToString:kBulk])
        && self.volumesView.value.length > 0) {
        
        // set new formatted content!
        paramValue.content = [NSString stringWithFormat:@"%@ %@", possibleValue.content, self.volumesView.value];
    }
    
    [[[self operationItemActionParameter] parameterValue] setOperationItemActionParameterValue:paramValue];
    [self valueChanged];
}


#pragma mark - TableView

- (NSString *)titleForSectionFooter {
    NSString *description = [[self operationItemActionParameter] information];
    if (!description.length) {
        description = NSLocalizedString(@"By de-selecting all values, the parameter will be ignored within the command to be executed.", @"Default Description for optional ParameterValues"); 
    }
    return description; 
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    NSString *identifier = @"cell";
    UITableViewCell *cell = [self.tableView dequeueReusableCellWithIdentifier:identifier];
    
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    
    OperationItemActionParameterValue *possibleValue = [self dataSourceItemAtIndexPath:indexPath];

    NSString *currentValueString;
    
    if ([possibleValue.content isEqualToString:kYes] || [possibleValue.content isEqualToString:kBulk]) {
        // YES or BULK? 
        // get the values for VOLRange / VOLList out of the special formatted value string

        // get current Value
        NSString *content = self.operationItemActionParameter.parameterValue.operationItemActionParameterValue.content;

        // check and seperate value with special formatted string
        // eg. "Yes VOLRange=100,200"
        if (content) {
            NSArray *parameterParts = [content componentsSeparatedByString:(@" ")];
            if (parameterParts.count == 2) {
                currentValueString = [parameterParts objectAtIndex:0];
                self.volumesView.value = [parameterParts objectAtIndex:1];
            }
        }
    }
    
    // cell has current value?
    if ([possibleValue.content isEqualToString:currentValueString]) {
        [self setSelectedItem:possibleValue];  
        if ([[self selectedItems] indexOfObject:possibleValue] < [[self selectedItems] count]) {
            [self selectCell:cell];
        } else {
            [self deselectCell:cell];
        }
    }

    cell.textLabel.text = possibleValue.content;
        
    return cell;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionParameterValue *possibleValue = [self.dataSourceItems objectAtIndex:indexPath.row];

    // uncheck handling
    if ([self didUncheckTableViewCellForOperationItemActionParameterValue:possibleValue atIndexPath:indexPath]) {
        return;
    }    

    [self selectCellAtIndexPath:indexPath];
    [self setCurrentValueWithPossibleValue:possibleValue];
    
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
}
@end
