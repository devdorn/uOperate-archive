//
//  StoragePool.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@interface StoragePool : BaseOperationItem

@property (nonatomic, copy) NSString *access;
@property (nonatomic, copy) NSString *activeDataPools;
@property (nonatomic, strong) NSDecimalNumber *amountMigrated;
@property (nonatomic, copy) NSString *cache;
@property (nonatomic, copy) NSString *collocate;
@property (nonatomic, copy) NSString *continueCopyOnError;

// Property renamed because of compiler Error:
// property's synthesized getter follows Cocoa naming convention for returning 'owned' objects
// StoragePool.h:19:39: note: property declared here
// @property (nonatomic, copy) NSString *copyStoragePools;

@property (nonatomic, copy) NSString *cpyStoragePools;
@property (nonatomic, copy) NSString * cRCData;
@property (nonatomic) NSUInteger delayPeriodForVolumeReuse;
@property (nonatomic, copy) NSString *storagePoolDescription;
@property (nonatomic, copy) NSString *deviceClassName;
@property (nonatomic) NSInteger elapsedMigrationTime;
@property (nonatomic, strong) NSDecimalNumber *estimatedCapacity;
@property (nonatomic) NSUInteger highMigPct;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic) NSUInteger lowMigPct;
@property (nonatomic) NSInteger maximumScratchVolumesAllowed;
@property (nonatomic, strong) NSDecimalNumber *maximumSizeThreshold;
@property (nonatomic, copy) NSString *migrationContinue;
@property (nonatomic) NSInteger migrationDelay;
@property (nonatomic, copy) NSString *migrationInProgess;
@property (nonatomic) NSUInteger migrationProcesses;
@property (nonatomic, copy) NSString *nextStoragePool;
@property (nonatomic) NSInteger numberOfScratchVolumesUsed;
@property (nonatomic, copy) NSString *offsiteReclamationLimit;
@property (nonatomic, copy) NSString *overflowLocation;
@property (nonatomic, strong) NSDecimalNumber *pctLogical;
@property (nonatomic) NSDecimalNumber *pctMigr;
@property (nonatomic) NSDecimalNumber *pctUtil;
@property (nonatomic, copy) NSString *reclaimStoragePool;
@property (nonatomic, copy) NSString *reclamationInProgress;
@property (nonatomic) NSUInteger reclamationProcesses;
@property (nonatomic) NSUInteger reclamationThreshold;
@property (nonatomic, copy) NSString *reclamationType;
@property (nonatomic) NSInteger shredCount;
@property (nonatomic) NSDecimalNumber *spaceTriggerUtil;
@property (nonatomic, copy) NSString *storagePoolDataFormat;
@property (nonatomic, copy) NSString *storagePoolName;
@property (nonatomic, copy) NSString *storagePoolType;
@property (nonatomic) DeviceClassAccessStrategie deviceClassAccessStrategie;

// >>>>> TBD: wait for Herbert 14.01.13 /bdo
@property (nonatomic, copy) NSString *autoCopy;
@property (nonatomic, copy) NSString *deDuplicateData;
@property (nonatomic) NSInteger identifyProcess;
//DUP_DATA_NOTSTORED
//DEUP_CLIENTDATA
// <<<< TBD: wait for Herbert 14.01.13 /bdo

@end