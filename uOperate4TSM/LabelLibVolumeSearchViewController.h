//
//  CheckInLibVolumeSearchViewControllerV2.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItemActionParameterValuesViewController.h"

@class LibVolLabelSourceView;
@class VolRangeAndVolListView;

@interface LabelLibVolumeSearchViewController : BaseOperationItemActionParameterValuesViewController <UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) VolRangeAndVolListView *volumesView;
@property (nonatomic, strong) LibVolLabelSourceView *libVolLabelSourceView;

@end
