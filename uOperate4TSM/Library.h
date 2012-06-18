//
//  Library.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 17.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItemDetail.h"

@interface Library : NSObject<OperationItemDetail>

@property (nonatomic, copy) NSString *libraryName;
@property (nonatomic, copy) NSString *libraryType;
@property (nonatomic) NSInteger acsId;
@property (nonatomic) NSInteger privateCategory;
@property (nonatomic) NSInteger scratchCategory;
@property (nonatomic ) NSInteger wormscratchCat;
@property (nonatomic, copy) NSString *externalMgr;
@property (nonatomic, getter = isShared) BOOL shared;
@property (nonatomic, getter = isLanFree) BOOL lanFree;
@property (nonatomic, getter = isObeyMountRetention) BOOL obeyMountRetention;
@property (nonatomic, copy) NSString *primaryLibMgr;
@property (nonatomic, copy) NSString *WWNNumber;
@property (nonatomic, copy) NSString *librarySerial;
@property (nonatomic, copy) NSString *autolabel;
@property (nonatomic, getter = isRelabelScratch) BOOL relabelScratch;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, strong) NSDate *lastUpdate;

@end
