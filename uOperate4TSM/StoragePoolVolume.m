//
//  StoragePoolVolume.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "StoragePoolVolume.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"

@implementation StoragePoolVolume

- (NSString *)title {
    return self.volumeName;
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    return [NSString stringWithFormat:@"%@ %@",
            [Common stringWithSpacesQuoted:self.storagePoolName],
            [Common stringWithSpacesQuoted:self.volumeName]];
}


- (OperationItemType)operationItemType {
    return [StoragePoolVolume operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Volumen Name" andValue:self.volumeName],
                              nil];
    return result;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"storagePoolName" andLabel:@"Storagepool Name"],
                              [[KeyLabelValue alloc] initWithKey:@"volumeName" andLabel:@"Volume Name"],
                              nil];
    return result;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    BOOL sortAscending = (sortDirection == SortDirectionAscending);
    
    NSSortDescriptor *baseDescriptor1 = [[NSSortDescriptor alloc] initWithKey:@"storagePoolName"
                                                                    ascending:sortAscending];
    NSSortDescriptor *baseDescriptor2 = [[NSSortDescriptor alloc] initWithKey:@"volumeName"
                                                                    ascending:sortAscending];
    
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];
    
    // special handling for BaseSort Keys
    if ([key isEqual: @"volumeName"]) {
        [result addObject:baseDescriptor2];
        [result addObject:baseDescriptor1];
    } else {
        if (![key isEqual: @"storagePoolName"]) {
            [result addObject:currentDescriptor];
        }
        [result addObject:baseDescriptor1];
        [result addObject:baseDescriptor2];
    }
    
    return result;

}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:OperationItemTypePath
                                                                                     andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"isHidden == NO"]];
    
    return result;
}

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeStoragePoolVolume;
}

@end
