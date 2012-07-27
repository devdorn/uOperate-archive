//
//  CheckInLibVolumeSearchViewControllerV2.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LabelLibVolumeSearchViewController.h"

@implementation LabelLibVolumeSearchViewController

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super initWithOperationItemActionParameter:operationItemActionParameter];
    if (self) {
    }
    return self;
}


#pragma mark - VolRangeAndVolListViewDelegate
- (BOOL)VolRangeAndVolListView:(VolRangeAndVolListView *)volRangeAndVolListView
          shouldReturnWithText:(NSString *)text {
    if (self.selectedItem) {
        [self.view endEditing:YES];
        return YES;
    }
    
    // validation?
    return NO;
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
        VolRangeAndVolListView *volumesView = [[VolRangeAndVolListView alloc] initWithFrame:volumesFrame];
        [containerView addSubview:volumesView];
    }
    return containerView;
}
@end
