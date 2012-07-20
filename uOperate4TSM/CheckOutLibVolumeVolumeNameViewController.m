//
//  CheckOutLibVolumeVolumeNameViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 20.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "CheckOutLibVolumeVolumeNameViewController.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameterComplexValue.h"

@implementation CheckOutLibVolumeVolumeNameViewController
@synthesize volumesView = _volumesView;

- (void)loadView {
    [super loadView];
    
    BOOL isModalInFormSheet = self.navigationController.modalPresentationStyle == UIModalPresentationFormSheet;
    CGFloat margin = 10.0f;
    
    if (isModalInFormSheet) {
        margin = 30.0f;
    }
    
    CGRect volumesFrame = CGRectMake(margin, margin, 
                                     self.contentView.frame.size.width - margin * 2, 
                                     volRangeAndVolListViewHeight);
    
    self.volumesView = [[VolRangeAndVolListView alloc] initWithFrame:volumesFrame];
    self.volumesView.delegate = self;
    self.volumesView.showVolumeSelection = YES;
    self.volumesView.showVolumesListButton = YES;
    self.volumesView.value = self.operationItemActionParameter.parameterValue.operationItemActionParameterValue.content;
    
    [self.contentView addSubview:self.volumesView];
    self.contentView.contentSize = CGSizeMake(self.contentView.frame.size.width, self.volumesView.frame.origin.y + volumesFrame.size.height);
}

- (BOOL)VolRangeAndVolListView:(VolRangeAndVolListView *)volRangeAndVolListView 
          shouldReturnWithText:(NSString *)text {
        [self.view endEditing:YES];
    OperationItemActionParameterValue *value;
    
    if (self.volumesView.value) {
        value = [[OperationItemActionParameterValue alloc] initWithType:self.operationItemActionParameter.type content:self.volumesView.value andOperationItemActionParameter:self.operationItemActionParameter];
    }
    
    self.operationItemActionParameter.parameterValue.operationItemActionParameterValue = value;
    [self valueChanged];
    
    return YES;
}

@end
