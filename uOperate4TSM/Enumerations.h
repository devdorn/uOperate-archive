//
//  LibraryVolumesSelectionMode.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

typedef enum {
    LibraryVolumesSelectionModeNone = -1,
    LibraryVolumesSelectionModeVolumeName = 0,
    LibraryVolumesSelectionModeVOLRange = 1,
    LibraryVolumesSelectionModeVOLList = 2
} LibraryVolumesSelectionMode;

typedef enum {
    SortDirectionAscending,
    SortDirectionDescending
} SortDirection;

typedef enum {
    No,
    Yes,
    Uncertain
} YesNoType;