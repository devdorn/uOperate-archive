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
@property (nonatomic) NSInteger logPoolPages;
@property (nonatomic, strong) NSDecimalNumber *logPoolPctUtil;
@property (nonatomic, strong) NSDecimalNumber *logPoolPctWait;
@property (nonatomic) NSInteger maximumExtension;
@property (nonatomic) NSInteger maximumReduction;
@property (nonatomic, strong) NSDecimalNumber *maxPctUtil;
@property (nonatomic) NSUInteger pageSize;
@property (nonatomic, strong) NSDecimalNumber *pctUtil;
@property (nonatomic) NSInteger physicalVolumes;
@property (nonatomic) NSInteger totalUsablePages;
@property (nonatomic) NSInteger usedPages;
@property (nonatomic) NSInteger spaceTriggerCount;


@end
