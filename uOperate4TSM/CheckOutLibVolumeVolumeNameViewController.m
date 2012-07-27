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

- (void)viewDidLoad {
    self.volumesView.showVolumeSelection = YES;
    self.volumesView.showVolumesListButton = YES;
    // we must set the volumeSelection befor we set the value!
    self.volumesView.value = self.operationItemActionParameter.parameterValue.operationItemActionParameterValue.content;
}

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

@end
