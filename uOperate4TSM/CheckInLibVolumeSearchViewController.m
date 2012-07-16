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
#import "VolRangeAndVolListView.h"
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
    
    [self.contentView addSubview:self.volumesView];
    self.contentView.contentSize = CGSizeMake(self.contentView.frame.size.width, self.volumesView.frame.origin.y + volumesFrame.size.height);
}


- (NSArray *)dataSourceItems {
    return [NSArray arrayWithObjects:kYes, kNo, kBulk, nil];
}

#pragma mark - TableView

- (NSString *)titleForSectionFooter {
    NSString *description = [[self operationItemActionParameter] information];
    if (!description.length) {
        description = NSLocalizedString(@"By de-selecting all values, the parameter will be ignored within the command to be executed.", @"Default Description for optional ParameterValues"); 
    }
    return description; 
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
   return [self.dataSourceItems count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    NSString *identifier = @"cell";
    UITableViewCell *cell = [self.tableView dequeueReusableCellWithIdentifier:identifier];
    
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    
    NSString *possibleValueString  = [self dataSourceItemAtIndexPath:indexPath];

    NSString *currentValueString = possibleValueString;
    if ([possibleValueString isEqualToString:kYes] || [possibleValueString isEqualToString:kNo]) {
        // YES or BULK?
        // get the values for VOLRange / VOLList

        // get current Value
        NSString *content = self.operationItemActionParameter.parameterValue.operationItemActionParameterValue.content;

        // Yes VOLRange=100,200
        if (content) {
            NSArray *parameterParts = [content componentsSeparatedByString:(@" ")];
            if (parameterParts.count == 2) {
                currentValueString = [parameterParts objectAtIndex:0];
                self.volumesView.value = [parameterParts objectAtIndex:1];
            }
        }
    }
    
    OperationItemActionParameterValue *paramValue = [[OperationItemActionParameterValue alloc] initWithType:self.operationItemActionParameter.type content:currentValueString andOperationItemActionParameter:self.operationItemActionParameter];
    
    // fist get the selection
    // cell has current value?
    if ([paramValue isEqual:[[[self operationItemActionParameter] parameterValue] operationItemActionParameterValue]]) {
        [self setSelectedItem:paramValue];  
        if ([[self selectedItems] indexOfObject:paramValue] < [[self selectedItems] count]) {
            [self selectCell:cell];
        } else {
            [self deselectCell:cell];
        }
    }

    cell.textLabel.text = possibleValueString;
        
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    NSString *valueString = [self.dataSourceItems objectAtIndex:indexPath.row];
    
    OperationItemActionParameterValue *paramValue = [[OperationItemActionParameterValue alloc] initWithType:self.operationItemActionParameter.type content:valueString andOperationItemActionParameter:self.operationItemActionParameter];

    // uncheck handling
    if ([self didUncheckTableViewCellForOperationItemActionParameterValue:paramValue atIndexPath:indexPath]) {
        return;
    }    

    // add value
    [self selectCellAtIndexPath:indexPath];
    
    // TODO: format string!
    if (([paramValue.content isEqualToString:kYes] || [paramValue.content isEqualToString:kNo])
        && self.volumesView.value.length > 0) {
        paramValue.content = [NSString stringWithFormat:@"%@ %@", valueString, self.volumesView.value];
    }
    
    [[[self operationItemActionParameter] parameterValue] setOperationItemActionParameterValue:paramValue];
    
    [[self selectedItems] addObject:paramValue];    
    [self valueChanged];
    
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
}
@end
