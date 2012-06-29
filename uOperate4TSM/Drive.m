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

- (OperationItemType)operationItemType {
    return OperationItemTypeDrive;
}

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
                          [[KeyLabelValue alloc]initWithLabel:@"Library Name" andValue:self.libraryName],
                          [[KeyLabelValue alloc]initWithLabel:@"Drive Name" andValue:self.driveName],
//                          [[KeyLabelValue alloc]initWithLabel:@"Dummy Text for Test" andValue:@"Prosciutto shankle short loin ham hock meatball chuck. Tongue pork pork belly, meatloaf pig flank tenderloin ham hock prosciutto venison bresaola pastrami jowl. Pork chop sirloin kielbasa ball tip, bacon hamburger corned beef ribeye flank brisket meatball short loin strip steak beef ribs pork loin. Chuck chicken frankfurter, prosciutto pork belly strip steak shankle spare ribs fatback venison sausage brisket turkey tail. Pork belly frankfurter shankle, biltong ham prosciutto ham hock short loin drumstick tri-tip pork loin swine jerky spare ribs. Flank sirloin prosciutto salami."],
                          [[KeyLabelValue alloc]initWithLabel:@"Device Type" andValue:self.deviceType],
                          [[KeyLabelValue alloc]initWithLabel:@"Online" andValue:[Common localizedBoolean:self.isOnline]],
                          [[KeyLabelValue alloc]initWithLabel:@"Read Formats" andValue:self.readFormats],
                          [[KeyLabelValue alloc]initWithLabel:@"Write Formats" andValue:self.writeFormats],                              
                          [[KeyLabelValue alloc]initWithLabel:@"Element Id" andValue:self.elementId],                              
                          [[KeyLabelValue alloc]initWithLabel:@"ACS Drive Id" andValue:self.acsDriveId],                                                            
                          [[KeyLabelValue alloc]initWithLabel:@"Drive State" andValue:self.driveState],                              
                          [[KeyLabelValue alloc]initWithLabel:@"Allocated to" andValue:self.allocatedTo],                                                            
                          [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],                                                            
                          [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                          [[KeyLabelValue alloc]initWithLabel:@"Cleaning Frequency" andValue:self.cleaningFrequency],                                                            
                          [[KeyLabelValue alloc]initWithLabel:@"Serial Number" andValue:self.driveSerial],                                                            
                          [[KeyLabelValue alloc]initWithLabel:@"Volume Name" andValue:self.volumeName],                                                            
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

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {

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

// TBD!!
+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSNumber *)version {
    NSMutableArray *result = [NSMutableArray array];
    return result;
}

@end
