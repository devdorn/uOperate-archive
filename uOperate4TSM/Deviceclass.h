//
//  Deviceclass.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@interface Deviceclass : BaseOperationItem

@property (nonatomic, copy) NSString *capcity;
@property (nonatomic) DeviceClassAccessStrategie deviceClassAccessStrategie;
@property (nonatomic, copy) NSString *deviceClassName;
@property (nonatomic, copy) NSString *deviceType;
@property (nonatomic, copy) NSString *directory;
@property (nonatomic, copy) NSString *driveEncryption;
@property (nonatomic, copy) NSString *format;
@property (nonatomic, copy) NSString *hLAddress;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, copy) NSString *libraryName;
@property (nonatomic, copy) NSString *minimumCapacity;
@property (nonatomic, copy) NSString *mountLimit;
@property (nonatomic) NSInteger mountRetention;
@property (nonatomic) NSInteger mountWait;
@property (nonatomic, copy) NSString *prefix;
@property (nonatomic) NSInteger retryInterval;
@property (nonatomic) NSInteger retryPeriod;
@property (nonatomic) NSInteger scaledCapacity;
@property (nonatomic, copy) NSString *serverName;
@property (nonatomic, copy) NSString *shared;
@property (nonatomic) NSInteger storagePoolCount;
@property (nonatomic, copy) NSString *worm;

@end