//
//  DatabaseLog.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItem.h"

@interface DatabaseLog : OperationItem

@property (nonatomic) NSInteger assignedCapacity;
@property (nonatomic) NSInteger availableSpace;
@property (nonatomic, strong) NSDate *consumptionResetDate;
@property (nonatomic) NSDecimal cumulativeConsumtion;
@property (nonatomic) NSInteger logPoolPages;
@property (nonatomic) NSDecimal logPoolPctUtil;
@property (nonatomic) NSDecimal logPoolPctWait;
@property (nonatomic) NSInteger maximumExtension;
@property (nonatomic) NSInteger maximumReduction;
@property (nonatomic) NSDecimal maxPctUtil;
@property (nonatomic) UInt8 pageSize;
@property (nonatomic) NSDecimal pctUtil;
@property (nonatomic) NSInteger physicalVolumes;
@property (nonatomic) NSInteger totalUsablePages;
@property (nonatomic) NSInteger usedPages;

@end
