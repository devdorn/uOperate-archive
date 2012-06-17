//
//  Drive.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Drive.h"
#import "KeyLabelValue.h"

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


- (NSString *)title {
    return [self driveName];
}
- (void)setTitel:(NSString *)titel {
    [self setDriveName:titel];
}


//- (BOOL)isEqual:(id)object {
//    if (![object isKindOfClass:[Drive class]]) {
//        return NO;
//    }
//    return [[self driveSerial] isEqual:[object driveSerial]];
//}

- (NSArray *)lableValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Library Name" andValue:self.libraryName],
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Drive Name" andValue:self.driveName],
//                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Dummy Text for Test" andValue:@"Prosciutto shankle short loin ham hock meatball chuck. Tongue pork pork belly, meatloaf pig flank tenderloin ham hock prosciutto venison bresaola pastrami jowl. Pork chop sirloin kielbasa ball tip, bacon hamburger corned beef ribeye flank brisket meatball short loin strip steak beef ribs pork loin. Chuck chicken frankfurter, prosciutto pork belly strip steak shankle spare ribs fatback venison sausage brisket turkey tail. Pork belly frankfurter shankle, biltong ham prosciutto ham hock short loin drumstick tri-tip pork loin swine jerky spare ribs. Flank sirloin prosciutto salami."],
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Device Type" andValue:self.deviceType],
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Online" andValue:(self.isOnline) ? @"Yes" : @"No"],
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Read Formats" andValue:self.readFormats],
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Write Formats" andValue:self.writeFormats],                              
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Element Id" andValue:self.elementId],                              
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"ACS Drive Id" andValue:self.acsDriveId],                                                            
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Drive State" andValue:self.driveState],                              
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Allocated to" andValue:self.allocatedTo],                                                            
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Last Update by (administrator)" andValue:self.lastUpdateBy],                                                            
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Cleaning Frequency" andValue:self.cleaningFrequency],                                                            
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Serial Number" andValue:self.driveSerial],                                                            
                          [[KeyLabelValue alloc]initWithLocalizedLabel:@"Volume Name" andValue:self.volumeName],                                                            
                          nil];
    
    return result;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                            [[KeyLabelValue alloc] initWithKey:@"libraryName" andLabel:@"Library Name"],
                            [[KeyLabelValue alloc] initWithKey:@"driveName" andLabel:@"Drive Name"],
                            [[KeyLabelValue alloc] initWithKey:@"deviceType" andLabel:@"Device Type"],
                            [[KeyLabelValue alloc] initWithKey:@"online" andLabel:@"Online"],
//                            [[KeyLabelValue alloc] initWithKey:@"readFormats" andLabel:@"Read Formats"],
//                            [[KeyLabelValue alloc] initWithKey:@"writeFormats" andLabel:@"Write Formats"],
                            [[KeyLabelValue alloc] initWithKey:@"elementId" andLabel:@"Element Id"],
//                            [[KeyLabelValue alloc] initWithKey:@"acsDriveId" andLabel:@"ACS Drive Id"],
                            [[KeyLabelValue alloc] initWithKey:@"driveState" andLabel:@"Drive State"],
//                            [[KeyLabelValue alloc] initWithKey:@"allocatedTo" andLabel:@"Allocated to"],
//                            [[KeyLabelValue alloc] initWithKey:@"lastUpdateBy" andLabel:@"Last Update by"],
//                            [[KeyLabelValue alloc] initWithKey:@"lastUpdate" andLabel:@"Last Update Date"],
//                            [[KeyLabelValue alloc] initWithKey:@"cleaningFrequency" andLabel:@"Cleaning Frequency"],
                            [[KeyLabelValue alloc] initWithKey:@"driveSerial" andLabel:@"Serial Number"],
//                            [[KeyLabelValue alloc] initWithKey:@"volumeName" andLabel:@"Volume Name"],
                            nil];
    
    return result;
}

+ (NSArray *)sortDescriptorsforKey:(NSString *)key sortDirection:(SortDirection)sortDirection {

    BOOL sortAscending = (sortDirection == SortDirectionAscending);
    
    NSSortDescriptor *baseDescriptor1 = [[NSSortDescriptor alloc] initWithKey:@"libraryName"
                                                                  ascending:sortAscending];
    NSSortDescriptor *baseDescriptor2 = [[NSSortDescriptor alloc] initWithKey:@"driveName"
                                                                ascending:sortAscending];
    // litle hack, because of boolean meaning
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                           /* beware of the hack above, don't use sortAscending :(*/
                                                                      ascending:
                                                                       (key == @"online")
                                                                       ? sortDirection = (sortDirection != SortDirectionAscending) 
                                                                        : (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];
    
    // special handling for BaseSort Keys
    if (key == @"driveName") {
        [result addObject:baseDescriptor2];
        [result addObject:baseDescriptor1];
    } else {
        if (key != @"libraryName") {
            [result addObject:currentDescriptor];
        }
        [result addObject:baseDescriptor1];
        [result addObject:baseDescriptor2];
    }
  
    return result;
}

@end
