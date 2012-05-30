//
//  Drive.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Drive.h"
#import "KeyValue.h"

@implementation Drive

@synthesize acsDriveId = _acsDriveId;
@synthesize allocatedTo = _allocatedTo;
@synthesize cleaningFrequency = _cleaningFrequency;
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
@synthesize volumeName = _volumeName;
@synthesize writeFormats = _writeFormats;


- (BOOL)isEqual:(id)object
{
    if (![object isKindOfClass:[Drive class]]) {
        return NO;
    }
    return [[self driveSerial] isEqual:[object driveSerial]];
}

- (NSArray *)returnLableValueListFromObject {
    // TBD!
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                          [[KeyValue alloc]initWithLocalizedKey:@"Library Name" andValue:self.libraryName],
                          [[KeyValue alloc]initWithLocalizedKey:@"Drive Name" andValue:self.driveName],
//                          [[KeyValue alloc]initWithLocalizedKey:@"Dummy Text for Test" andValue:@"Prosciutto shankle short loin ham hock meatball chuck. Tongue pork pork belly, meatloaf pig flank tenderloin ham hock prosciutto venison bresaola pastrami jowl. Pork chop sirloin kielbasa ball tip, bacon hamburger corned beef ribeye flank brisket meatball short loin strip steak beef ribs pork loin. Chuck chicken frankfurter, prosciutto pork belly strip steak shankle spare ribs fatback venison sausage brisket turkey tail. Pork belly frankfurter shankle, biltong ham prosciutto ham hock short loin drumstick tri-tip pork loin swine jerky spare ribs. Flank sirloin prosciutto salami."],
                          [[KeyValue alloc]initWithLocalizedKey:@"Device Type" andValue:self.deviceType],
                          [[KeyValue alloc]initWithLocalizedKey:@"Online" andValue:(self.isOnline) ? @"Yes" : @"No"],
                          [[KeyValue alloc]initWithLocalizedKey:@"Read Formats" andValue:self.readFormats],
                          [[KeyValue alloc]initWithLocalizedKey:@"Write Formats" andValue:self.writeFormats],                              
                          [[KeyValue alloc]initWithLocalizedKey:@"Element Id" andValue:self.elementId],                              
                          [[KeyValue alloc]initWithLocalizedKey:@"ACS Drive Id" andValue:self.acsDriveId],                                                            
                          [[KeyValue alloc]initWithLocalizedKey:@"Drive State" andValue:self.driveState],                              
                          [[KeyValue alloc]initWithLocalizedKey:@"Allocated to" andValue:self.allocatedTo],                                                            
                          [[KeyValue alloc]initWithLocalizedKey:@"Last Update by (administrator)" andValue:self.lastUpdateBy],                                                            
                          [[KeyValue alloc]initWithLocalizedKey:@"Last Update Date/Time" andValue:self.lastUpdate],
                          [[KeyValue alloc]initWithLocalizedKey:@"Cleaning Frequency" andValue:self.cleaningFrequency],                                                            
                          [[KeyValue alloc]initWithLocalizedKey:@"Serial Number" andValue:self.driveSerial],                                                            
                          [[KeyValue alloc]initWithLocalizedKey:@"Volume Name" andValue:self.volumeName],                                                            
                          nil];
    
    return result;
}

@end
