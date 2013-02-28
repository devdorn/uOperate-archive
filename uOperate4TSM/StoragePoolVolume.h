//
//  StoragePoolVolume.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"
#import "StoragePool.h"

@interface StoragePoolVolume : BaseOperationItem

@property (nonatomic, weak) StoragePool *storagePool;

@property (nonatomic, copy) NSString *access;
@property (nonatomic, strong) NSDate *beginReclaimPeriod;
@property (nonatomic, strong) NSDate *dateBecamePending;
@property (nonatomic, strong) NSDate *dateLastRead;
@property (nonatomic, strong) NSDate *dateLastWritten;
@property (nonatomic, copy) NSString *deviceClassName;
@property (nonatomic, copy) NSString *driveEncryptionKeyManager;
@property (nonatomic, strong) NSDate *endReclaimPeriod;
@property (nonatomic, strong) NSDecimalNumber *estimatedCapacity;
@property (nonatomic, copy) NSString *errorState;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, copy) NSString *mvsLanfreeCapable;
@property (nonatomic) NSInteger numberOfReadErrors;
@property (nonatomic) NSInteger numberOfTimesMounted;
@property (nonatomic) NSInteger numberOfWritableSides;
@property (nonatomic) NSInteger numberOfWriteErrors;
@property (nonatomic, strong) NSDecimalNumber *pctReclaimableSpace;
@property (nonatomic, strong) NSDecimalNumber *pctUtil;
@property (nonatomic) NSInteger scaledCapacityApplied;
@property (nonatomic, copy) NSString *scratchVolume;
@property (nonatomic, copy) NSString *storagePoolName;
@property (nonatomic, copy) NSString *volumeLocation;
@property (nonatomic, copy) NSString *volumeName;
@property (nonatomic, copy) NSString *volumeStatus;
@property (nonatomic) NSInteger writePassNumber;

// we use the onfirmation from storagepool
//@property (nonatomic) DeviceClassAccessStrategie deviceClassAccessStrategie;
//@property (nonatomic, copy) NSString *reclamationType;


+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems withStoragePool:(StoragePool *)storagePool andVersion:(NSString *)version;

@end