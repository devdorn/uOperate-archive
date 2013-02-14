//
//  Drive.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@interface Drive : BaseOperationItem

@property (nonatomic, copy) NSString *acsDriveId;
@property (nonatomic, copy) NSString *allocatedTo;
@property (nonatomic, copy) NSString *cleaningFrequency;
@property (nonatomic, copy) NSString *deviceType;
@property (nonatomic, copy) NSString *driveName;
@property (nonatomic, copy) NSString *driveSerial;
@property (nonatomic, copy) NSString *driveState;
@property (nonatomic) NSUInteger *elementId;
@property (nonatomic, copy) NSString *online;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, copy) NSString *libraryName;
@property (nonatomic, copy) NSString *readFormats;
@property (nonatomic, copy) NSString *volumeName;
@property (nonatomic, copy) NSString *writeFormats;

@end