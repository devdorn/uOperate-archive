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
@property (nonatomic) BOOL backupTriggerExists;
@property (nonatomic, copy) NSString *backupType;
@property (nonatomic, strong) NSDecimalNumber *bufferPoolPages;
@property (nonatomic, strong) NSDecimalNumber *cacheHitPct;
@property (nonatomic, strong) NSDecimalNumber *cacheWaitPct;
@property (nonatomic) NSInteger dbReorgEst;
@property (nonatomic, strong) NSDate *dbReorgEstTime;
@property (nonatomic, copy) NSString *deviceclass;
@property (nonatomic) NSInteger expansionPercentage;
@property (nonatomic, copy) NSString *expansionPrefix;
@property (nonatomic) NSInteger fullPercentage;
@property (nonatomic, copy) NSString *incrementalDeviceclass;
@property (nonatomic, strong) NSDate *lastBackupDate;
@property (nonatomic) NSInteger logFullPct;
@property (nonatomic) NSInteger maximumExtension;
@property (nonatomic) NSInteger maximumReduction;
@property (nonatomic) NSInteger maximumSize;
@property (nonatomic, strong) NSDecimalNumber *maxPctUtil;
@property (nonatomic) NSInteger minInterval;
@property (nonatomic) NSInteger minLogFree;
@property (nonatomic, copy) NSString *mirrorPrefix1;
@property (nonatomic, copy) NSString *mirrorPrefix2;
@property (nonatomic, readonly) NSString *mirrorPrefixes;
@property (nonatomic) NSInteger numberBackupIncrementals;
@property (nonatomic) NSInteger numIncremental;
@property (nonatomic) NSInteger pageSize;
@property (nonatomic, strong) NSDecimalNumber *pctUtil;
@property (nonatomic) NSInteger permPageLimit;
@property (nonatomic) NSInteger physicalVolumes;
@property (nonatomic) BOOL spaceTriggerExists;
@property (nonatomic, strong) NSDecimalNumber *totalBufferRequests;
@property (nonatomic) NSInteger totalUsablePages;
@property (nonatomic) NSInteger usedPages;
@property (nonatomic) NSInteger usedPermPages;

@end
