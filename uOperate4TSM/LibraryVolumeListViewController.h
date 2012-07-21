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

@interface LibraryVolumeListViewController : BaseOperationItemListViewController

@property (nonatomic, strong) Library *currentLibrary;

- (id)initWithLibrary:(Library *)library;

@end
