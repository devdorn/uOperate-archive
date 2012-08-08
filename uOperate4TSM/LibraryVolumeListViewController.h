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
#import "CustomActionPopUpController.h"

@class Library;
@class LibraryVolumeListViewController;

@protocol LibraryVolumeListViewControllerDelegate <NSObject>
- (void)libraryVolumeListViewController:(LibraryVolumeListViewController *)libraryVolumeListViewController didFinishWithSelectedLibraryVolumes:(NSMutableArray *)selectedVolumes;
@end

@interface LibraryVolumeListViewController : BaseOperationItemListViewController<ListFilterListViewControllerDelegate, CustomActionPopUpController> {
    NSMutableArray *_libVolList;
    NSMutableArray *_filteredLibVolList;
    NSArray *_preselectedLibraryVolumeNames;
    BOOL _hasNoResults;
    BOOL _canPreselect;
    BOOL _allData;
}

@property (nonatomic, strong) Library *currentLibrary;
@property (nonatomic) LibraryVolumesSelectionMode selectionMode;

@property (nonatomic, strong) UIBarButtonItem *cancelButton;
@property (nonatomic, strong) UIBarButtonItem *doneButton;
@property (nonatomic, strong) NSMutableArray *listFilterProperties;
@property (nonatomic, weak) id <LibraryVolumeListViewControllerDelegate> delegate;


- (id)initWithLibrary:(Library *)library selectionMode:(LibraryVolumesSelectionMode)selectionMode andPreSelectedLibraryVolumes:(NSArray *)preselectedLibraryVolumeNames;

@end
