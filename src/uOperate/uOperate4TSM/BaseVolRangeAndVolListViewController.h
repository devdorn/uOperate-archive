//
//  VolRangeAndVolListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 27.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItemActionParameterValuesViewController.h"
#import "VolRangeAndVolListView.h"

@interface BaseVolRangeAndVolListViewController : BaseOperationItemActionParameterValuesViewController<VolRangeAndVolListViewDelegate>

@property (nonatomic, strong) VolRangeAndVolListView *volumesView;

- (void)setParameterValueWithVolumesViewValue;

@end



