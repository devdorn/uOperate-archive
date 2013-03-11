//
//  DatabaseLog.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "TsmDatabaseLog.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"


@implementation TsmDatabaseLog

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeTsmDatabaseLog;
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
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];
    
    [result addObject:currentDescriptor];
    
    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
//    if (!operationItems.count) {
//        return nil;
//    }
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:TsmDatabaseLog.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

- (NSString *)title {
    return @"Database Log";
}

- (OperationItemType)operationItemType {
    return [TsmDatabaseLog operationItemTypeForClass];
}

@end
