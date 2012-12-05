//
//  Library.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 17.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItem.h"

@interface Library : OperationItem

@property (nonatomic, copy) NSString *libraryName;
@property (nonatomic, copy) NSString *libraryType;
@property (nonatomic) NSInteger acsId;
@property (nonatomic) NSInteger privateCategory;
@property (nonatomic) NSInteger scratchCategory;
@property (nonatomic) NSInteger wormScratchCat;
@property (nonatomic, copy) NSString *externalMgr;
@property (nonatomic) YesNoType shared;
@property (nonatomic) YesNoType lanFree;
@property (nonatomic) YesNoType obeyMountRetention;
@property (nonatomic, copy) NSString *primaryLibMgr;
@property (nonatomic, copy) NSString *WWNNumber;
@property (nonatomic, copy) NSString *librarySerial;
@property (nonatomic, copy) NSString *autolabel;
@property (nonatomic) YesNoType relabelScratch;
@property (nonatomic) YesNoType resetDrives;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, strong) NSDate *lastUpdate;

@end
