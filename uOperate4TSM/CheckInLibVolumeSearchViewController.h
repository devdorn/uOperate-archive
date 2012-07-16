//
//  CheckInLibVolumeSearchViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItemActionParameterValuesTableViewController.h"

@class VolRangeAndVolListView;

@interface CheckInLibVolumeSearchViewController : BaseOperationItemActionParameterValuesTableViewController

@property (nonatomic, strong) VolRangeAndVolListView *volumesView;

@end
