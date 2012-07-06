//
//  CheckInLibVolumeSearchViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "CheckInLibVolumeSearchViewController.h"
#import "VolRangeAndVolListView.h"

@implementation CheckInLibVolumeSearchViewController

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super initWithOperationItemActionParameter:operationItemActionParameter];
    if (self) {
    }
    return self;
}

- (void)loadView {
    [super loadView];
    
    VolRangeAndVolListView *volumesView = [[VolRangeAndVolListView alloc] initWithFrame:self.contentView.frame];
    [self.contentView addSubview:volumesView];
    XLog(@"Title = %@", volumesView.titleLabel.text);
}

@end
