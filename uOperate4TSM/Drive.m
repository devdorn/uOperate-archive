//
//  Drive.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Drive.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"

@implementation Drive

- (void)setDriveName:(NSString *)driveName {
    _driveName = driveName;
    self.title = driveName;
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    // only if not dismount volume
    if (operationItemAction.identifier != 10203) {
        return [NSString stringWithFormat:@"%@ %@",
                [Common stringWithSpacesQuoted:self.libraryName],
                [Common stringWithSpacesQuoted:self.driveName]];
    }
    return nil;
}

- (NSString *)additionalParameterValuesForAction:(OperationItemAction *)operationItemAction {
    NSString *result = nil;
    
    switch (operationItemAction.identifier) {
        case 10201:{
            //online
            result = @"ONLine=Yes";
            break;
        }
        case 10202:{
            //offline
            result = @"ONLine=No";
            break;
        }
        case 10203:{
            //dismount volume
            result = [Common stringWithSpacesQuoted:self.volumeName];
            break;
        }
    }
    
    return result;
}

- (OperationItemType)operationItemType {
    return [Drive operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                          [[KeyLabelValue alloc]initWithLabel:@"Library Name" andValue:self.libraryName],
                          [[KeyLabelValue alloc]initWithLabel:@"Drive Name" andValue:self.driveName],
                          [[KeyLabelValue alloc]initWithLabel:@"Device Type" andValue:self.deviceType],
                          [[KeyLabelValue alloc]initWithLabel:@"Online" andValue:self.online],
                          [[KeyLabelValue alloc]initWithLabel:@"Read Formats" andValue:self.readFormats],
                          [[KeyLabelValue alloc]initWithLabel:@"Write Formats" andValue:self.writeFormats],                              
                          [[KeyLabelValue alloc]initWithLabel:@"Element Id" andValue:[NSNumber numberWithInt:self.elementId]],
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

#pragma mark - Sort

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                            [[KeyLabelValue alloc] initWithKey:@"libraryName" andLabel:@"Library Name"],
                            [[KeyLabelValue alloc] initWithKey:@"driveName" andLabel:@"Drive Name"],
                            [[KeyLabelValue alloc] initWithKey:@"deviceType" andLabel:@"Device Type"],
                            [[KeyLabelValue alloc] initWithKey:@"online" andLabel:@"Online"],
                            [[KeyLabelValue alloc] initWithKey:@"elementId" andLabel:@"Element Id"],
                            [[KeyLabelValue alloc] initWithKey:@"driveState" andLabel:@"Drive State"],
                            [[KeyLabelValue alloc] initWithKey:@"driveSerial" andLabel:@"Serial Number"],
                            nil];
    return result;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {

    BOOL sortAscending = (sortDirection == SortDirectionAscending);
    
    NSSortDescriptor *baseDescriptor1 = [[NSSortDescriptor alloc] initWithKey:@"libraryName"
                                                                  ascending:sortAscending];
    NSSortDescriptor *baseDescriptor2 = [[NSSortDescriptor alloc] initWithKey:@"driveName"
                                                                ascending:sortAscending];
    // little hack, because of boolean meaning
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                           /* beware of the hack above, don't use sortAscending :(*/
                                                                      ascending:
                                                                       ([key isEqual: @"online"])
                                                                       ? sortDirection = (sortDirection != SortDirectionAscending) 
                                                                        : (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];
    
    // special handling for BaseSort Keys
    if ([key isEqual: @"driveName"]) {
        [result addObject:baseDescriptor2];
        [result addObject:baseDescriptor1];
    } else {
        if (![key isEqual: @"libraryName"]) {
            [result addObject:currentDescriptor];
        }
        [result addObject:baseDescriptor1];
        [result addObject:baseDescriptor2];
    }
  
    return result;
}


#pragma mark - Actions

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:Drive.operationItemTypeForClass
                                                                                     andOperationItems:operationItems];

    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    BOOL hasVolume = YES;
    for (BaseOperationItem *item in operationItems) {
        Drive *drv = (Drive *)item;
        hasVolume &= drv.volumeName.length > 0;
    }
    
    if (!hasVolume) {
        // check item dependent actions
        OperationItemAction *dismountVol = [OperationItemActionsReader operationItemActionForName:@"DISMOUNT VOLUME"
                                                                                          inArray:result];
        dismountVol.hidden = YES;
    }
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"isHidden == NO"]];
    return result;
}

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeDrive;
}

@end
