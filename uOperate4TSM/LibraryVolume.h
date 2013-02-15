//
//  LibraryVolume.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseOperationItem.h"

#define kOwnerFilterName @"owner"
#define kOwnerFilterTitle @"Owner"

@class Library; 

@interface LibraryVolume : BaseOperationItem

@property (nonatomic) NSInteger cleaningsLeft;
@property (nonatomic, copy) NSString *devType;
@property (nonatomic) NSInteger homeElement;
@property (nonatomic, copy) NSString *lastUse;
@property (nonatomic, copy) NSString *libraryName;
@property (nonatomic, copy) NSString *mediaType;
@property (nonatomic, copy) NSString *owner;
@property (nonatomic, copy) NSString *status;
@property (nonatomic, copy) NSString *volumeName;

//@property (nonatomic, weak) Library *library;

@end
