//
//  CheckOutLibVolumeVolumeNameViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 20.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "CheckOutLibVolumeVolumeNameViewController.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameterGroup.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameterComplexValue.h"
#import "LibraryVolumeListViewController.h"
#import "Library.h"
#import "LibraryVolume.h"

@implementation CheckOutLibVolumeVolumeNameViewController

#pragma mark - VolRangeAndVolListViewDelegate
- (void)showLibraryVolumesControllerWithVolumesRepresentationMode:(LibraryVolumesSelectionMode)libraryVolumesSelectionMode andSelectedLibraryVolumes:(NSArray *)selectedItems {

    self.selectedItems = selectedItems;
    self.libraryVolumesSelectionMode = libraryVolumesSelectionMode;
    
    // HOOOOO!!
    Library *currentLibray = [self.operationItemActionParameter.operationItemActionParameterGroup.operationItemAction.operationItems objectAtIndex:0];

    LibraryVolumeListViewController *libvolController = [[LibraryVolumeListViewController alloc] initWithLibrary:currentLibray selectionMode:self.libraryVolumesSelectionMode andPreSelectedLibraryVolumes:self.selectedItems];

    libvolController.delegate = self;
    [self.navigationController pushViewController:libvolController animated:YES];
}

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

#pragma mark - LibraryVolumeListViewControllerDelegate
- (void)libraryVolumeListViewController:(LibraryVolumeListViewController *)libraryVolumeListViewController didFinishWithSelectedLibraryVolumes:(NSMutableArray *)selectedVolumes {
    
    NSMutableArray *volumeNames = [[NSMutableArray alloc] init];
    for (LibraryVolume *libraryVolume in selectedVolumes) {
        [volumeNames addObject:libraryVolume.volumeName];
    }
    
    // e.g. VOLRange=100,200
    NSString *selectionMode = [Common textForLibraryVolumesSelectionMode:self.libraryVolumesSelectionMode];
    NSString *value = [NSString stringWithFormat:@"%@=%@", selectionMode,[volumeNames componentsJoinedByString:@","]];
        
    self.volumesView.value = value;
    
    [self setParameterValueWithVolumesViewValue];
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
    self.volumesView.showVolumeSelection = YES;
    self.volumesView.showVolumesListButton = YES;
    self.volumesView.value = self.operationItemActionParameter.parameterValue.operationItemActionParameterValue.content;
    
    [self.contentView addSubview:self.volumesView];
    self.contentView.contentSize = CGSizeMake(self.contentView.frame.size.width, self.volumesView.frame.origin.y + volumesFrame.size.height);
}

@end
