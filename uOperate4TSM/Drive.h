//
//  Drive.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationsDetail.h"

@class Server;


@interface Drive : NSObject<OperationsDetail>

@property (nonatomic, copy) NSString *libraryName;
@property (nonatomic, copy) NSString *driveName;
@property (nonatomic, copy) NSString *deviceType;
@property (nonatomic, getter = isOnline) BOOL online;
@property (nonatomic, copy) NSString *readFormats;
@property (nonatomic, copy) NSString *writeFormats;
@property (nonatomic, copy) NSString *elementId;
@property (nonatomic, copy) NSString *acsDriveId;
@property (nonatomic, copy) NSString *driveSerial;
@property (nonatomic, copy) NSString *driveState;
@property (nonatomic, copy) NSString *allocatedTo;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *cleanFrequency;
@property (nonatomic, copy) NSString *serialNumber;
@property (nonatomic, copy) NSString *volumeName;

@end
