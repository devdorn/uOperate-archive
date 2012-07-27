//
//  CheckInLibVolumeSearchViewControllerV2.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LabelLibVolumeSearchViewController.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameterComplexValue.h"

#define kYes @"Yes"
#define kBulk @"Bulk"

@implementation LabelLibVolumeSearchViewController

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super initWithOperationItemActionParameter:operationItemActionParameter];
    if (self) {}
    return self;
}

- (void)setCurrentValueWithPossibleValue:(OperationItemActionParameterValue *)possibleValue {
    XLog();
    if (!possibleValue) {
        self.operationItemActionParameter.parameterValue.operationItemActionParameterValue = nil;
        return;
    }
    
    // create a new container for our formatted value
    OperationItemActionParameterValue *paramValue = [[OperationItemActionParameterValue alloc] initWithType:possibleValue.type content:possibleValue.content andOperationItemActionParameter:nil];
    
    // format string to special format. We need to save more then one value here
    if (self.volumesView.value.length > 0) {
        // set new formatted content!
        paramValue.content = [NSString stringWithFormat:@"%@ %@", possibleValue.content, self.volumesView.value];
    }
    
    self.operationItemActionParameter.parameterValue.operationItemActionParameterValue = paramValue;
    [self valueChanged];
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

- (NSArray *)additionalDataSourceItems {
    return [NSArray arrayWithObjects:
            [self preparedOperationItemActionValueWithContent:kYes],
            [self preparedOperationItemActionValueWithContent:kBulk],
            nil];
}

#pragma mark - TableView
- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    if (section == 0) {
        return volRangeAndVolListViewHeight + DEFAULT_MARGIN_BOTTOM;
    }
    return 0;
}

- (UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section {
    UIView *containerView;
    
    if (section == 0) {
        containerView = [[UIView alloc] initWithFrame:CGRectMake(DEFAULT_MARGIN_TOP, 0, tableView.frame.size.width, volRangeAndVolListViewHeight + DEFAULT_MARGIN_TOP)];
        
        CGFloat leftMargin = 10.0f;
        if (Common.isIPad) {
            leftMargin = 30.0f;
        }
        
        CGRect volumesFrame = CGRectMake(leftMargin, 0, containerView.frame.size.width - 2 * leftMargin, volRangeAndVolListViewHeight);
        _volumesView = [[VolRangeAndVolListView alloc] initWithFrame:volumesFrame];
        _volumesView.delegate = self;
        [containerView addSubview:_volumesView];
    }
    return containerView;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    // we only want to interfere for section 0
    if (indexPath.section == 0) {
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
    } else {
        [super tableView:tableView didSelectRowAtIndexPath:indexPath];
    }
}



@end
