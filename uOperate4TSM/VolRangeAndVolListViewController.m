//
//  VolRangeAndVolListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 27.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "VolRangeAndVolListViewController.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameterComplexValue.h"

@implementation VolRangeAndVolListViewController

- (BOOL)VolRangeAndVolListView:(VolRangeAndVolListView *)volRangeAndVolListView
          shouldReturnWithText:(NSString *)text {
    
    [self.view endEditing:YES];
    
    [self setParameterValueWithVolumesViewValue];
    return YES;
}

- (void)setParameterValueWithVolumesViewValue {
    OperationItemActionParameterValue *value;
    
    if (self.volumesView.value) {
        value = [[OperationItemActionParameterValue alloc] initWithType:self.operationItemActionParameter.type content:self.volumesView.value andOperationItemActionParameter:self.operationItemActionParameter];
    }
    
    self.operationItemActionParameter.parameterValue.operationItemActionParameterValue = value;
    [self valueChanged];
}

- (void)viewDidLoad {
    self.volumesView.showVolumeSelection = YES;
    self.volumesView.showVolumesListButton = YES;
    self.volumesView.value = self.operationItemActionParameter.parameterValue.operationItemActionParameterValue.content;
}

#pragma mark -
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
    [self.contentView addSubview:self.volumesView];
    self.contentView.contentSize = CGSizeMake(self.contentView.frame.size.width, self.volumesView.frame.origin.y + volumesFrame.size.height);
}

@end
