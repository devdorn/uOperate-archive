//
//  Library.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 17.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@interface Library : BaseOperationItem

@property (nonatomic) NSInteger acsId;
@property (nonatomic, copy) NSString *autolabel;
@property (nonatomic, copy) NSString *externalMgr;
@property (nonatomic, copy) NSString *lanFree;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, copy) NSString *libraryName;
@property (nonatomic, copy) NSString *librarySerial;
@property (nonatomic, copy) NSString *libraryType;
@property (nonatomic, copy) NSString *obeyMountRetention;
@property (nonatomic, copy) NSString *primaryLibMgr;
@property (nonatomic) NSInteger privateCategory;
@property (nonatomic, copy) NSString *relabelScratch;
@property (nonatomic, copy) NSString *resetDrives;
@property (nonatomic) NSInteger scratchCategory;
@property (nonatomic, copy) NSString *shared;
@property (nonatomic) NSInteger wormScratchCat;

@end
