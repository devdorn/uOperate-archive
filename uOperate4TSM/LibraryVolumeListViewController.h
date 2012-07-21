//
//  LibraryVolumeListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseOperationItemListViewController.h"

@class Library;
@class LibVolSearchBar;

@interface LibraryVolumeListViewController : BaseOperationItemListViewController

@property (nonatomic, strong) Library *currentLibrary;
@property (nonatomic, strong) LibVolSearchBar *libVolSearchBar;

- (id)initWithLibrary:(Library *)library;

@end
