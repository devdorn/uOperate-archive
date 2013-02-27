//
//  LibraryVolume.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LibraryVolume.h"
#import "KeyLabelValue.h"

@implementation LibraryVolume

- (OperationItemType)operationItemType {
    return [LibraryVolume operationItemTypeForClass];
}

- (void)setVolumeName:(NSString *)volumeName {
    _volumeName = volumeName;
    self.title = volumeName;
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    return [NSString stringWithFormat:@"%@ %@",
            [Common stringWithSpacesQuoted:self.libraryName],
            [Common stringWithSpacesQuoted:self.volumeName]];
}


- (NSArray *)labelValueListFromObject {
   NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                            [[KeyLabelValue alloc]initWithLabel:@"Library Name" andValue:self.libraryName],
                            [[KeyLabelValue alloc]initWithLabel:@"Volume Name" andValue:self.volumeName], 
                            [[KeyLabelValue alloc]initWithLabel:@"Status" andValue:self.status],
                            [[KeyLabelValue alloc]initWithLabel:@"Owner" andValue:self.owner],
                            [[KeyLabelValue alloc]initWithLabel:@"Last Use" andValue:self.lastUse],
                            [[KeyLabelValue alloc]initWithLabel:@"Home Element" andValue:[NSNumber numberWithInt:self.homeElement]],
                             [[KeyLabelValue alloc]initWithLabel:@"Cleanings Left" andValue:[NSNumber numberWithInt:self.cleaningsLeft]],
                             [[KeyLabelValue alloc]initWithLabel:@"Device Type" andValue:self.devType],
                             [[KeyLabelValue alloc]initWithLabel:@"Media Type" andValue:self.mediaType],
                             nil];
    return result;
}

#pragma mark - Filter

+ (NSArray *)entityFilterProperties {
    NSMutableArray *filterProperties = [[NSMutableArray alloc] init];
    
    // VolumeName
    ListFilterProperty *volumeFilter = [[ListFilterProperty alloc] initWithName:@"volumeName" filterValue:nil andPossibleFilterValues:nil];
    volumeFilter.title = @"Volume Name";
    [filterProperties addObject:volumeFilter];
    
    // Status
    ListFilterProperty *statusFilter = [[ListFilterProperty alloc] initWithName:@"status" filterValue:nil andPossibleFilterValues:[[NSMutableArray alloc] initWithObjects:[[PossibleFilterValue alloc] initWithFilterValue:@"private"],[[PossibleFilterValue alloc] initWithFilterValue:@"scratch"], nil]];
    
    statusFilter.title = @"Status";
    
    [filterProperties addObject:statusFilter];
    
    // Server
    // Values are requested when FilterDialog opened
    ListFilterProperty *serverFilter = [[ListFilterProperty alloc] initWithName:kOwnerFilterName filterValue:nil];
    serverFilter.title = kOwnerFilterTitle;
    [filterProperties addObject:serverFilter];
    serverFilter.multiselect = YES;
    
    return filterProperties;
}


#pragma mark - Sort

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"volumeName" andLabel:@"Volume Name"],
                              [[KeyLabelValue alloc] initWithKey:@"status" andLabel:@"Status"],
                              [[KeyLabelValue alloc] initWithKey:@"owner" andLabel:@"Owner"],
                              [[KeyLabelValue alloc] initWithKey:@"homeElement" andLabel:@"Home Element"],
                              [[KeyLabelValue alloc] initWithKey:@"lastUse" andLabel:@"Last Use"],
                              nil];
    
    return result;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    
    BOOL sortAscending = (sortDirection == SortDirectionAscending);
    
    NSSortDescriptor *baseDescriptor = [[NSSortDescriptor alloc] initWithKey:@"volumeName"
                                                                    ascending:sortAscending];

    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];

    NSMutableArray *result = [NSMutableArray array];
    
    // special handling for BaseSort Keys
    if ([key isEqual: @"volumeName"]) {
        [result addObject:baseDescriptor];
    } else {
        [result addObject:currentDescriptor];
        [result addObject:baseDescriptor];
    }
    
    return result;
}

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeLibraryVolume;
}

@end
