//
//  Drive.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Drive.h"

@implementation Drive

@synthesize acsDriveId = _acsDriveId;
@synthesize allocatedTo = _allocatedTo;
@synthesize cleanFrequency = _cleanFrequency;
@synthesize driveName = _driveName;
@synthesize driveState = _driveState;
@synthesize element = _element;
@synthesize lastUpdate = _lastUpdate;
@synthesize lastUpdateBy = _lastUpdateBy;
@synthesize libraryName = _libraryName;
@synthesize online = _online;
@synthesize readFormats = _readFormats;
@synthesize serialNumber = _serialNumber;
@synthesize volumeName = _volumeName;
@synthesize writeFormats = _writeFormats;


- (BOOL)isEqual:(id)object
{
    if (![object isKindOfClass:[Drive class]]) {
        return NO;
    }
    return [[self serialNumber] isEqual:[object serialNumber]];
}

@end
