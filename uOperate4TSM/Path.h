//
//  Path.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItem.h"

@interface Path : OperationItem

@property (nonatomic, copy) NSString *destinationName;
@property (nonatomic, copy) NSString *destionationType;
@property (nonatomic, copy) NSString *device;
@property (nonatomic, copy) NSString *directory;
@property (nonatomic, copy) NSString *externalManager;
@property (nonatomic) NSInteger initiatorId;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, copy) NSString *libraryName;
@property (nonatomic, copy) NSString *lun;
@property (nonatomic, copy) NSString *nodeName;
@property (nonatomic, getter = isOnline) BOOL online;
@property (nonatomic, copy) NSString *sourceName;
@property (nonatomic, copy) NSString *sourceType;
@property (nonatomic, getter = isAutoDetect) BOOL autoDetect;

@end
