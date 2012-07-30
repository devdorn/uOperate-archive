//
//  CheckInLibVolumeSearchViewControllerV2.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItemActionParameterValuesViewController.h"
#import "VolRangeAndVolListView.h"

@interface LabelLibVolumeSearchViewController : OperationItemActionParameterValuesViewController<VolRangeAndVolListViewDelegate> {
    UIView *_footerView;
}

@property (nonatomic, strong) VolRangeAndVolListView *volumesView;

@end
