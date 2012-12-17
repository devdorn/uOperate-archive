//
//  CheckOutLibVolumeVolumeNameViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 20.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseOperationItemActionParameterValuesViewController.h"
#import "BaseVolRangeAndVolListViewController.h"
#import "LibraryVolumeListViewController.h"

@interface CheckOutLibVolumeVolumeNameViewController : BaseVolRangeAndVolListViewController<LibraryVolumeListViewControllerDelegate>

@property (nonatomic, strong) NSArray *selectedItems;
@property (nonatomic) LibraryVolumesSelectionMode libraryVolumesSelectionMode;

@end
