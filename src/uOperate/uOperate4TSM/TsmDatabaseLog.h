//
//  DatabaseLog.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@interface TsmDatabaseLog : BaseOperationItem

@property (nonatomic) NSInteger assignedCapacity;
@property (nonatomic) NSInteger availableSpace;
@property (nonatomic, strong) NSDate *consumptionResetDate;
@property (nonatomic, strong) NSDecimalNumber *cumulativeConsumtion;
@property (nonatomic) NSInteger expansionPercentage;
@property (nonatomic, copy) NSString *expansionPrefix;
@property (nonatomic) NSInteger fullPercentage;
@property (nonatomic) NSInteger logPoolPages;
@property (nonatomic, strong) NSDecimalNumber *logPoolPctUtil;
@property (nonatomic, strong) NSDecimalNumber *logPoolPctWait;
@property (nonatomic) NSInteger maximumExtension;
@property (nonatomic) NSInteger maximumReduction;
@property (nonatomic) NSInteger maximumSize;
@property (nonatomic, strong) NSDecimalNumber *maxPctUtil;
@property (nonatomic, copy) NSString *mirrorPrefix1;
@property (nonatomic, copy) NSString *mirrorPrefix2;
@property (nonatomic, readonly) NSString *mirrorPrefixes;
@property (nonatomic) NSInteger pageSize;
@property (nonatomic, strong) NSDecimalNumber *pctUtil;
@property (nonatomic) NSInteger physicalVolumes;
@property (nonatomic) BOOL spaceTriggerExists;
@property (nonatomic) NSInteger totalUsablePages;
@property (nonatomic) NSInteger usedPages;


@end
