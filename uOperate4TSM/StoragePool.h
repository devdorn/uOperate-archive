//
//  StoragePool.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItem.h"

@interface StoragePool : OperationItem

@property (nonatomic, copy) NSString *access;
@property (nonatomic, copy) NSString *activeDataPools;
@property (nonatomic) NSDecimal amountMigrated;
@property (nonatomic, copy) NSString *collate;
@property (nonatomic, copy) NSString *continueCopyOnError;

// Property renamed because of compiler Error:
// property's synthesized getter follows Cocoa naming convention for returning 'owned' objects
// StoragePool.h:19:39: note: property declared here
// @property (nonatomic, copy) NSString *copyStoragePools;

@property (nonatomic, copy) NSString *cpyStoragePools;
@property (nonatomic, copy) NSString *cRCData;
@property (nonatomic) UInt8 delayPeriodForVolumeReuse;
@property (nonatomic, copy) NSString *description;
@property (nonatomic, copy) NSString *deviceClassName;
@property (nonatomic) NSInteger elapsedMigrationTime;
@property (nonatomic) NSDecimal estimatedCapacity;
@property (nonatomic) UInt8 highMigPct;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic) UInt8 lowMigPct;
@property (nonatomic) NSInteger maximumScratchVolumesAllowed;
@property (nonatomic) NSDecimal maximumSizeThreshold;
@property (nonatomic, copy) NSString *migrationContinue;
@property (nonatomic) NSInteger migrationDelay;
@property (nonatomic, copy) NSString *migrationInProgess;
@property (nonatomic) UInt8 migrationProcesses;
@property (nonatomic, copy) NSString *nextStoragePool;
@property (nonatomic) NSInteger numberOfScratchColumesUsed;
@property (nonatomic, copy) NSString *offsiteReclamationLimit;
@property (nonatomic, copy) NSString *overflowLocation;
@property (nonatomic) NSDecimal pctLogical;
@property (nonatomic) NSDecimal pctMigr;
@property (nonatomic) NSDecimal pctUtil;
@property (nonatomic, copy) NSString *reclaimStoragePool;
@property (nonatomic, copy) NSString *reclamationInProgress;
@property (nonatomic) UInt8 reclamationProcess;
@property (nonatomic) UInt8 reclamationThreshold;
@property (nonatomic, copy) NSString *reclamationType;
@property (nonatomic) NSInteger shredCount;
@property (nonatomic) NSDecimal spaceTriggerUtil;
@property (nonatomic, copy) NSString *storagePoolDataFormat;
@property (nonatomic, copy) NSString *storagePoolName;
@property (nonatomic, copy) NSString *storagePoolType;

@end