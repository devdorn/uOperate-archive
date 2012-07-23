//
//  LibraryVolumeListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseOperationItemListViewController.h"
#import "LibVolSearchBar.h"

typedef enum {
    LibraryVolumesSelectionModeNone = -1,
    LibraryVolumesSelectionModeVolumeName = 0,
    LibraryVolumesSelectionModeVOLRange = 1,
    LibraryVolumesSelectionModeVOLList = 2
}LibraryVolumesSelectionMode;

@class Library;

@interface LibraryVolumeListViewController : BaseOperationItemListViewController<LibVolSearchBarDelegate, UIPickerViewDelegate, UIPickerViewDataSource> {
    UIPickerView *_statusPicker;
    UIPickerView *_serverPicker;
    NSArray *_statusList;
    NSArray *_serverSourceList;
    NSMutableArray *_serverSelectionList;
    
    NSString *_selectedStatus;
    Server *_selectedServer;
    NSString *_volumeNameSearchText;
    
    NSArray *_libVolList;
    NSArray *_filteredLibVolList;
    
    BOOL _hasNoResults;
}

@property (nonatomic, strong) Library *currentLibrary;
@property (nonatomic, strong) LibVolSearchBar *libVolSearchBar;
@property (nonatomic) LibraryVolumesSelectionMode selectionMode;

- (id)initWithLibrary:(Library *)library selectionMode:(LibraryVolumesSelectionMode)selectionMode andPreSelectedLibraryVolumes:(NSArray *)preselectedLibraryVolumes;

@end
