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
#import "Library.h"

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

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    //last cleaning stuff

    if (self.operationItemActionParameter.parameterValue.operationItemActionParameterValue) {
        NSArray *parameterParts = [self.operationItemActionParameter.parameterValue.operationItemActionParameterValue.content componentsSeparatedByString:(@" ")];
        // if only one part, it must be NO, otherwhise we have no valid value and can delete ist
        if (parameterParts.count == 1 
            && [parameterParts objectAtIndex:0] != kNo) {
            self.operationItemActionParameter.parameterValue.operationItemActionParameterValue = nil;
            [self valueChanged];
        }
    }
}

#pragma mark - VolRangeAndVolListViewDelegate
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


- (BOOL)shouldInsertBulk {
    Library *currentLibray = [self.operationItemActionParameter.operationItems objectAtIndex:0];
    return [currentLibray.libraryType isEqualToString:@"SCSI"];
}

- (NSArray *)additionalDataSourceItems {
    NSMutableArray *result = [NSMutableArray arrayWithObjects:
            [self preparedOperationItemActionValueWithContent:kYes],
            [self preparedOperationItemActionValueWithContent:kNo], nil];
    
    if ([self shouldInsertBulk]) {
        [result addObject:[self preparedOperationItemActionValueWithContent:kBulk]];
    }
    
    return result;
}

- (void)setCurrentValueWithPossibleValue:(OperationItemActionParameterValue *)possibleValue {
    if (!possibleValue) {
        self.operationItemActionParameter.parameterValue.operationItemActionParameterValue = nil;
    } else {
        // create a new container for our formatted value
        OperationItemActionParameterValue *paramValue = [[OperationItemActionParameterValue alloc] initWithType:possibleValue.type content:possibleValue.content andOperationItemActionParameter:nil];

        // format string to special format. We need to save more then one value here
        if (([possibleValue.content isEqualToString:kYes] || [possibleValue.content isEqualToString:kBulk])
            && self.volumesView.value.length > 0) {
            // set new formatted content!
            paramValue.content = [NSString stringWithFormat:@"%@ %@", possibleValue.content, self.volumesView.value];
        } 

        self.volumesView.enabled = ![possibleValue.content isEqualToString:kNo];

        self.operationItemActionParameter.parameterValue.operationItemActionParameterValue = paramValue;
    }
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

    NSString *comparableValue;
    
    // get current Value
    NSString *content = self.operationItemActionParameter.parameterValue.operationItemActionParameterValue.content;

    if (content) {
        if ([content isEqualToString:kNo]) {
            comparableValue = kNo;
        } else if ([possibleValue.content isEqualToString:kYes] || [possibleValue.content isEqualToString:kBulk]) {
            // YES or BULK? 
            // get the values for VOLRange / VOLList out of the special formatted value string

            // check and seperate value with special formatted string
            // eg. "Yes VOLRange=100,200"
            NSArray *parameterParts = [content componentsSeparatedByString:(@" ")];
            if (parameterParts.count == 2) {
                comparableValue = [parameterParts objectAtIndex:0];
                self.volumesView.value = [parameterParts objectAtIndex:1];
            }
        }
    }
    
    self.volumesView.enabled = ![comparableValue isEqualToString:kNo];
    
    // cell has current value?
    if ([possibleValue.content isEqualToString:comparableValue]) {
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
    OperationItemActionParameterValue *possibleValue = [self dataSourceItemAtIndexPath:indexPath];

     self.volumesView.enabled = YES;

    // uncheck handling
    if ([self didUncheckTableViewCellForOperationItemActionParameterValue:possibleValue atIndexPath:indexPath]) {
        [self setCurrentValueWithPossibleValue:nil];        
        return;
    }    

    [self selectCellAtIndexPath:indexPath];
    [self setCurrentValueWithPossibleValue:possibleValue];
    
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
}

#pragma mark - 

- (void)loadView {
    [super loadView];
    
    BOOL isModalInFormSheet = (self.navigationController.modalPresentationStyle == UIModalPresentationFormSheet);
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

@end
