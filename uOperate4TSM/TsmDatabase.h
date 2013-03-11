//
//  TsmDatabase.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@interface TsmDatabase : BaseOperationItem

@property (nonatomic) NSInteger assignedCapacity;
@property (nonatomic) NSInteger availableSpace;
@property (nonatomic, strong) NSDecimalNumber *backupChangedMB;
@property (nonatomic, strong) NSDecimalNumber *backupChangedPct;
@property (nonatomic, copy) NSString *backupRunning;
@property (nonatomic, copy) NSString *backupType;
@property (nonatomic, strong) NSDecimalNumber *bufferPoolPages;
@property (nonatomic, strong) NSDecimalNumber *cacheHitPct;
@property (nonatomic, strong) NSDecimalNumber *cacheWaitPct;
@property (nonatomic) NSInteger dbReorgEst;
@property (nonatomic, strong) NSDate *dbReorgEstTime;
@property (nonatomic, strong) NSDate *lastBackupDate;
@property (nonatomic) NSInteger maximumExtension;
@property (nonatomic) NSInteger maximumReduction;
@property (nonatomic, strong) NSDecimalNumber *maxPctUtil;
@property (nonatomic) NSInteger numberBackupIncrementals;
@property (nonatomic) NSInteger pageSize;
@property (nonatomic, strong) NSDecimalNumber *pctUtil;
@property (nonatomic) NSInteger permPageLimit;
@property (nonatomic) NSInteger physicalVolumes;
@property (nonatomic, strong) NSDecimalNumber *totalBufferRequests;
@property (nonatomic) NSInteger totalUsablePages;
@property (nonatomic) NSInteger usedPages;
@property (nonatomic) NSInteger usedPermPages;

@property (nonatomic) NSInteger dbSpaceTriggerCount;
@property (nonatomic) NSInteger backUpSpaceTriggerCount;

@end
