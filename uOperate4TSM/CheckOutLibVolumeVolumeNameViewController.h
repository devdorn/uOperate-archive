//
//  CheckOutLibVolumeVolumeNameViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 20.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseOperationItemActionParameterValuesViewController.h"
#import "VolRangeAndVolListView.h"

@interface CheckOutLibVolumeVolumeNameViewController : BaseOperationItemActionParameterValuesViewController<VolRangeAndVolListViewDelegate>

@property (nonatomic, strong) VolRangeAndVolListView *volumesView;


@end
