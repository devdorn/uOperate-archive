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
@synthesize deviceType = _deviceType;
@synthesize driveState = _driveState;
@synthesize driveSerial = _driveSerial;
@synthesize elementId = _elementId;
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

- (NSDictionary *)returnLableValueListFromObject {
    // TBD!
    NSDictionary *result = [[NSDictionary alloc] initWithObjectsAndKeys:
                            _libraryName, @"Library Name", 
                            _driveName, @"Drive Name",
                            @"Dummy Text for Test with width and so and whatever content you like",  @"Dummy Text for Test"
                            , nil];
    return result;
}

@end
