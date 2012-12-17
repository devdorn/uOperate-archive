//
//  CheckInLibVolumeSearchViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItemActionParameterValuesTableViewController.h"
#import "VolRangeAndVolListView.h"

@interface CheckInLibVolumeSearchViewController : BaseOperationItemActionParameterValuesTableViewController<VolRangeAndVolListViewDelegate>

@property (nonatomic, strong) VolRangeAndVolListView *volumesView;

@end
