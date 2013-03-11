//
//  TsmDatabase.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "TsmDatabase.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"


@implementation TsmDatabase

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeTsmDatabase;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"availableSpace" andLabel:@"Avail.Space"],
                              [[KeyLabelValue alloc] initWithKey:@"assignedCapacity" andLabel:@"Capacity"],
                              [[KeyLabelValue alloc] initWithKey:@"maximumExtension" andLabel:@"Max. Extension"],
                              [[KeyLabelValue alloc] initWithKey:@"maximumReduction" andLabel:@"Max. Reduction"],
                              [[KeyLabelValue alloc] initWithKey:@"pageSize" andLabel:@"Page Size"],
                              [[KeyLabelValue alloc] initWithKey:@"totalUsablePages" andLabel:@"Usable Pages"],
                              [[KeyLabelValue alloc] initWithKey:@"usedPages" andLabel:@"Used Pages"],
                              [[KeyLabelValue alloc] initWithKey:@"pctUtil" andLabel:@"Pct.Util."],
                              [[KeyLabelValue alloc] initWithKey:@"maxPctUtil" andLabel:@"Max Pct. Util."],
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
    
    if (!operationItems.count) {
        return nil;
    }
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:TsmDatabase.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
       // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

- (NSString *)title {
    return @"Database";
}

- (OperationItemType)operationItemType {
    return [TsmDatabase operationItemTypeForClass];
}





@end
