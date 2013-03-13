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
                              [[KeyLabelValue alloc] initWithKey:@"availableSpace" andLabel:@"Available Space"],
                              [[KeyLabelValue alloc] initWithKey:@"assignedCapacity" andLabel:@"Assigned Capacity"],
                              [[KeyLabelValue alloc] initWithKey:@"maximumExtension" andLabel:@"Maximum Extension"],
                              [[KeyLabelValue alloc] initWithKey:@"maximumReduction" andLabel:@"Maximum Reduction"],
                              [[KeyLabelValue alloc] initWithKey:@"pageSize" andLabel:@"Page Size"],
                              [[KeyLabelValue alloc] initWithKey:@"totalUsablePages" andLabel:@"Total Usable Pages"],
                              [[KeyLabelValue alloc] initWithKey:@"usedPages" andLabel:@"Used Pages"],
                              [[KeyLabelValue alloc] initWithKey:@"pctUtil" andLabel:@"Pct Util"],
                              [[KeyLabelValue alloc] initWithKey:@"maxPctUtil" andLabel:@"Max. Pct Util"],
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
    
    if (operationItems.count != 1) {
        return nil;
    }
    
    TsmDatabaseLog *databaseLog = [operationItems objectAtIndex:0];
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:TsmDatabaseLog.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    
    
    OperationItemAction *defineSpaceTrigger = [OperationItemActionsReader operationItemActionForName:@"DEFine SPACETrigger LOG"                                                                                                    inArray:result];
    OperationItemAction *updateSpaceTrigger = [OperationItemActionsReader operationItemActionForName:@"UPDate SPACETrigger LOG"                                                                                                    inArray:result];
    OperationItemAction *deleteSpaceTrigger = [OperationItemActionsReader operationItemActionForName:@"DELete SPACETrigger LOG"                                                                                                    inArray:result];
    
    defineSpaceTrigger.hidden = databaseLog.spaceTriggerExists;
    updateSpaceTrigger.hidden = !databaseLog.spaceTriggerExists;
    deleteSpaceTrigger.hidden = !databaseLog.spaceTriggerExists;
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

- (NSString *)title {
    return @"Database Log";
}

- (NSString *)mirrorPrefixes {
    NSMutableArray *prefixes = [[NSMutableArray alloc] init];
    
    if (self.mirrorPrefix1) {
        [prefixes addObject:self.mirrorPrefix1];
    }
    
    if (self.mirrorPrefix2) {
        [prefixes addObject:self.mirrorPrefix2];
    }
    
    if (prefixes.count > 0) {
        return [prefixes componentsJoinedByString:@","];
    }
    
    return nil;
}

- (OperationItemType)operationItemType {
    return [TsmDatabaseLog operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Available Space (MB)" andValue:[NSNumber numberWithInt:self.availableSpace]],
                              [[KeyLabelValue alloc]initWithLabel:@"Assigned Capacity (MB)" andValue:[NSNumber numberWithInt:self.assignedCapacity]],
                              [[KeyLabelValue alloc]initWithLabel:@"Maximum Extension (MB)" andValue:[NSNumber numberWithInt:self.maximumExtension]],
                              [[KeyLabelValue alloc]initWithLabel:@"Maximum Reduction (MB)" andValue:[NSNumber numberWithInt:self.maximumReduction]],
                              [[KeyLabelValue alloc]initWithLabel:@"Page Size (bytes)" andValue:[NSNumber numberWithInt:self.pageSize]],
                              [[KeyLabelValue alloc]initWithLabel:@"Total Usable Pages" andValue:[NSNumber numberWithInt:self.totalUsablePages]],
                              [[KeyLabelValue alloc]initWithLabel:@"Used Pages" andValue:[NSNumber numberWithInt:self.usedPages]],
                              [[KeyLabelValue alloc]initWithLabel:@"Pct Util" andValue:self.pctUtil],
                              [[KeyLabelValue alloc]initWithLabel:@"Max. Pct Util" andValue:self.maxPctUtil],
                              [[KeyLabelValue alloc]initWithLabel:@"Physical Volumes" andValue:[NSNumber numberWithInt:self.physicalVolumes]],
                              [[KeyLabelValue alloc]initWithLabel:@"Log Pool Pages" andValue:[NSNumber numberWithInt:self.logPoolPages]],
                              [[KeyLabelValue alloc]initWithLabel:@"Log Pool Pct. Util" andValue:self.logPoolPctUtil],
                              [[KeyLabelValue alloc]initWithLabel:@"Log Pool Pct. Wait" andValue:self.logPoolPctWait],
                              [[KeyLabelValue alloc]initWithLabel:@"Cumulative Consumption (MB)" andValue:self.cumulativeConsumtion],
                              [[KeyLabelValue alloc]initWithLabel:@"Consumption Reset Date/Time" andValue:self.consumptionResetDate],
                              nil];
    return result;
}

@end
