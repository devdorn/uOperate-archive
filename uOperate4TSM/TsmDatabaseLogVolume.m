//
//  TsmDatabaseLogVolume.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "TsmDatabaseLogVolume.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"

@implementation TsmDatabaseLogVolume

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeTsmDatabaseLogVolume;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"sourceName" andLabel:@"Source Name"],
                              [[KeyLabelValue alloc] initWithKey:@"sourceType" andLabel:@"Source Type"],
                              [[KeyLabelValue alloc] initWithKey:@"destinationName" andLabel:@"Destination Name"],
                              [[KeyLabelValue alloc] initWithKey:@"destionationType" andLabel:@"Destination Type"],
                              [[KeyLabelValue alloc] initWithKey:@"libraryName" andLabel:@"Library Name"],
                              [[KeyLabelValue alloc] initWithKey:@"device" andLabel:@"Device"],
                              [[KeyLabelValue alloc] initWithKey:@"online" andLabel:@"Online"],
                              nil];
    return result;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    BOOL sortAscending = (sortDirection == SortDirectionAscending);
    
    NSSortDescriptor *baseDescriptor1 = [[NSSortDescriptor alloc] initWithKey:@"cpy1Name"
                                                                    ascending:sortAscending];
    NSSortDescriptor *baseDescriptor2 = [[NSSortDescriptor alloc] initWithKey:@"cpy1Status"
                                                                    ascending:sortAscending];
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];
    
    // ignore baseDiscriptor in current sort request
    if (![key isEqual: @"cpy1Name"] && ![key isEqual: @"cpy1Status"]) {
        [result addObject:currentDescriptor];
    }
    
    [result addObject:baseDescriptor1];
    [result addObject:baseDescriptor2];
    
    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
    //    if (!operationItems.count) {
    //        return nil;
    //    }
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:TsmDatabaseLogVolume.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

- (NSString *)title {
    return self.cpy1Name;
}

- (OperationItemType)operationItemType {
    return [TsmDatabaseLogVolume operationItemTypeForClass];
}

@end
