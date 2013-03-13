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
    
    if (operationItems.count != 1) {
        return nil;
    }
    
    TsmDatabase *database = [operationItems objectAtIndex:0];
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:TsmDatabase.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    
    OperationItemAction *defineBackupTrigger = [OperationItemActionsReader operationItemActionForName:@"DEFine DBBackuptrigger"                                                                                                    inArray:result];
    OperationItemAction *updateBackupTrigger = [OperationItemActionsReader operationItemActionForName:@"UPDate DBBackuptrigger"                                                                                                    inArray:result];
    OperationItemAction *deleteBackupTrigger = [OperationItemActionsReader operationItemActionForName:@"DELete DBBackuptrigger"                                                                                                    inArray:result];
    
    OperationItemAction *defineSpaceTrigger = [OperationItemActionsReader operationItemActionForName:@"DEFine SPACETrigger DB"                                                                                                    inArray:result];
    OperationItemAction *updateSpaceTrigger = [OperationItemActionsReader operationItemActionForName:@"UPDate SPACETrigger DB"                                                                                                    inArray:result];
    OperationItemAction *deleteSpaceTrigger = [OperationItemActionsReader operationItemActionForName:@"DELete SPACETrigger DB"                                                                                                    inArray:result];
    
    defineBackupTrigger.hidden = database.backupTriggerExists;
    updateBackupTrigger.hidden = !database.backupTriggerExists;
    deleteBackupTrigger.hidden = !database.backupTriggerExists;
    
    defineSpaceTrigger.hidden = database.spaceTriggerExists;
    updateSpaceTrigger.hidden = !database.spaceTriggerExists;
    deleteSpaceTrigger.hidden = !database.spaceTriggerExists;
        
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

- (NSString *)title {
    return @"Database";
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
    return [TsmDatabase operationItemTypeForClass];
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
                              [[KeyLabelValue alloc]initWithLabel:@"Buffer Pool Pages" andValue:self.bufferPoolPages],
                              [[KeyLabelValue alloc]initWithLabel:@"Total Buffer Requests" andValue:self.totalBufferRequests],
                              [[KeyLabelValue alloc]initWithLabel:@"Cache Hit Pct." andValue:self.cacheHitPct],
                              [[KeyLabelValue alloc]initWithLabel:@"Cache Wait Pct." andValue:self.cacheWaitPct],
                              [[KeyLabelValue alloc]initWithLabel:@"Backup in Progress?" andValue:self.backupRunning],
                              [[KeyLabelValue alloc]initWithLabel:@"Type of Backup" andValue:self.backupType],
                              [[KeyLabelValue alloc]initWithLabel:@"Incrementals Since Last Full" andValue:[NSNumber numberWithInt:self.numberBackupIncrementals]],
                              [[KeyLabelValue alloc]initWithLabel:@"Changed Since Last Backup (MB)" andValue:self.backupChangedMB],
                              [[KeyLabelValue alloc]initWithLabel:@"Percentage Changed" andValue:self.backupChangedPct],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Complete Backup Date/Time" andValue:self.lastBackupDate],
                              [[KeyLabelValue alloc]initWithLabel:@"Estimate of Recoverable Space (MB)" andValue:[NSNumber numberWithInt:self.dbReorgEst]],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Estimate of Recoverable Space" andValue:self.dbReorgEstTime],
                              [[KeyLabelValue alloc]initWithLabel:@"Used Permanent Pages" andValue:[NSNumber numberWithInt:self.usedPermPages]],
                              [[KeyLabelValue alloc]initWithLabel:@"Permanent Page Limit" andValue:[NSNumber numberWithInt:self.permPageLimit]],
                              nil];
    return result;
}

@end
