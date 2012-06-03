//
//  Drive.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Drive.h"
#import "LabelValue.h"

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
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                          [[LabelValue alloc]initWithLocalizedLabel:@"Library Name" andValue:self.libraryName],
                          [[LabelValue alloc]initWithLocalizedLabel:@"Drive Name" andValue:self.driveName],
//                          [[LabelValue alloc]initWithLocalizedLabel:@"Dummy Text for Test" andValue:@"Prosciutto shankle short loin ham hock meatball chuck. Tongue pork pork belly, meatloaf pig flank tenderloin ham hock prosciutto venison bresaola pastrami jowl. Pork chop sirloin kielbasa ball tip, bacon hamburger corned beef ribeye flank brisket meatball short loin strip steak beef ribs pork loin. Chuck chicken frankfurter, prosciutto pork belly strip steak shankle spare ribs fatback venison sausage brisket turkey tail. Pork belly frankfurter shankle, biltong ham prosciutto ham hock short loin drumstick tri-tip pork loin swine jerky spare ribs. Flank sirloin prosciutto salami."],
                          [[LabelValue alloc]initWithLocalizedLabel:@"Device Type" andValue:self.deviceType],
                          [[LabelValue alloc]initWithLocalizedLabel:@"Online" andValue:(self.isOnline) ? @"Yes" : @"No"],
                          [[LabelValue alloc]initWithLocalizedLabel:@"Read Formats" andValue:self.readFormats],
                          [[LabelValue alloc]initWithLocalizedLabel:@"Write Formats" andValue:self.writeFormats],                              
                          [[LabelValue alloc]initWithLocalizedLabel:@"Element Id" andValue:self.elementId],                              
                          [[LabelValue alloc]initWithLocalizedLabel:@"ACS Drive Id" andValue:self.acsDriveId],                                                            
                          [[LabelValue alloc]initWithLocalizedLabel:@"Drive State" andValue:self.driveState],                              
                          [[LabelValue alloc]initWithLocalizedLabel:@"Allocated to" andValue:self.allocatedTo],                                                            
                          [[LabelValue alloc]initWithLocalizedLabel:@"Last Update by (administrator)" andValue:self.lastUpdateBy],                                                            
                          [[LabelValue alloc]initWithLocalizedLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                          [[LabelValue alloc]initWithLocalizedLabel:@"Cleaning Frequency" andValue:self.cleaningFrequency],                                                            
                          [[LabelValue alloc]initWithLocalizedLabel:@"Serial Number" andValue:self.driveSerial],                                                            
                          [[LabelValue alloc]initWithLocalizedLabel:@"Volume Name" andValue:self.volumeName],                                                            
                          nil];
    
    return result;
}

+ (NSArray *)returnEntitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                             NSLocalizedString(@"Library Name",nil),                                                            
                             NSLocalizedString(@"Drive Name",nil), 
                             NSLocalizedString(@"Device Type",nil), 
                             NSLocalizedString(@"Online",nil), 
                             NSLocalizedString(@"Read Formats",nil), 
                             NSLocalizedString(@"Write Formats",nil), 
                             NSLocalizedString(@"Element Id",nil), 
                             NSLocalizedString(@"ACS Drive Id",nil),                               
                             NSLocalizedString(@"Drive State",nil),                               
                             NSLocalizedString(@"Allocated to",nil),                               
                             NSLocalizedString(@"Last Update by",nil),                               
                             NSLocalizedString(@"Last Update Date",nil),                               
                             NSLocalizedString(@"Cleaning Frequency",nil),                                                             
                             NSLocalizedString(@"Serial Number",nil),                                                             
                             NSLocalizedString(@"Volume Name",nil),                                                             
                              nil];
    
    return result;
}


@end
