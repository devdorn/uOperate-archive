//
//  LibraryVolumeListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseOperationItemListViewController.h"
#import "ListFilterListViewController.h"

typedef enum {
    LibraryVolumesSelectionModeNone = -1,
    LibraryVolumesSelectionModeVolumeName = 0,
    LibraryVolumesSelectionModeVOLRange = 1,
    LibraryVolumesSelectionModeVOLList = 2
}LibraryVolumesSelectionMode;

@class Library;

@interface LibraryVolumeListViewController : BaseOperationItemListViewController<ListFilterListViewControllerDelegate> {
    NSMutableArray *_libVolList;
    NSMutableArray *_filteredLibVolList;
    
    NSMutableArray *_filterProperties;
    BOOL _hasNoResults;
}

@property (nonatomic, strong) Library *currentLibrary;
@property (nonatomic) LibraryVolumesSelectionMode selectionMode;

@property (nonatomic, strong)  UIBarButtonItem *cancelButton;
@property (nonatomic, strong)  UIBarButtonItem *doneButton;
@property (nonatomic, readonly, strong) NSMutableArray * filterProperties;

- (id)initWithLibrary:(Library *)library selectionMode:(LibraryVolumesSelectionMode)selectionMode andPreSelectedLibraryVolumes:(NSArray *)preselectedLibraryVolumes;

@end
