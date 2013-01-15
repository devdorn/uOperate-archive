//
//  StoragePool.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "StoragePool.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"

@implementation StoragePool

- (void)setStoragePoolName:(NSString *)storagePoolName {
    _storagePoolName = storagePoolName;
    self.title = storagePoolName;
    self.contextString = [Common stringWithSpacesQuoted:storagePoolName];
}

- (OperationItemType)operationItemType {
    return [StoragePool operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Storage Pool Name" andValue:self.storagePoolName],
                              [[KeyLabelValue alloc]initWithLabel:@"Storage Pool Type" andValue:self.storagePoolType],
                              [[KeyLabelValue alloc]initWithLabel:@"Device Class Name" andValue:self.deviceClassName],
                              [[KeyLabelValue alloc]initWithLabel:@"Estimated Capacity" andValue:self.estimatedCapacity],
                              [[KeyLabelValue alloc]initWithLabel:@"Space Trigger Util" andValue:self.spaceTriggerUtil],
                              [[KeyLabelValue alloc]initWithLabel:@"Pct Util" andValue:self.pctUtil],
                              [[KeyLabelValue alloc]initWithLabel:@"Pct Migr" andValue:self.pctMigr],
                              [[KeyLabelValue alloc]initWithLabel:@"Pct Logical" andValue:self.pctLogical],
                              [[KeyLabelValue alloc]initWithLabel:@"High Mig Pct" andValue:[NSNumber numberWithUnsignedInteger:self.highMigPct]],
                              [[KeyLabelValue alloc]initWithLabel:@"Low Mig Pct" andValue:[NSNumber numberWithUnsignedInteger:self.lowMigPct]],
                              [[KeyLabelValue alloc]initWithLabel:@"Migration Processes" andValue:[NSNumber numberWithUnsignedInteger:self.migrationProcesses]],
                              [[KeyLabelValue alloc]initWithLabel:@"Next Storage Pool" andValue:self.nextStoragePool],
                              [[KeyLabelValue alloc]initWithLabel:@"Max. Size Threshold" andValue:self.maximumSizeThreshold],
                              [[KeyLabelValue alloc]initWithLabel:@"Access" andValue:self.access],
                              [[KeyLabelValue alloc]initWithLabel:@"Description" andValue:self.storagePoolDescription],
                              [[KeyLabelValue alloc]initWithLabel:@"Overflow Location" andValue:self.overflowLocation],
                              [[KeyLabelValue alloc]initWithLabel:@"Cache Migrated Files?" andValue:self.cache],
                              [[KeyLabelValue alloc]initWithLabel:@"Collocate?" andValue:self.collocate],
                              [[KeyLabelValue alloc]initWithLabel:@"Reclamation Threshold" andValue:[NSNumber numberWithUnsignedInteger:self.reclamationThreshold]],
                              [[KeyLabelValue alloc]initWithLabel:@"Max. Scratch Volumes" andValue:[NSNumber numberWithUnsignedInteger:self.maximumScratchVolumesAllowed]],
                              [[KeyLabelValue alloc]initWithLabel:@"Num. Scratch Volumes Used" andValue:[NSNumber numberWithUnsignedInteger:self.numberOfScratchColumesUsed]],
                              [[KeyLabelValue alloc]initWithLabel:@"Delay Period for Volume Reuse" andValue:[NSNumber numberWithUnsignedInteger:self.delayPeriodForVolumeReuse]],
                              [[KeyLabelValue alloc]initWithLabel:@"Migration in Progress?" andValue:self.migrationInProgess],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              [[KeyLabelValue alloc]initWithLabel:@"Reclaim Storage Pool" andValue:self.reclaimStoragePool],
                              [[KeyLabelValue alloc]initWithLabel:@"Migration Delay" andValue:[NSNumber numberWithUnsignedInteger:self.migrationDelay]],
                              [[KeyLabelValue alloc]initWithLabel:@"Migration Continue" andValue:self.migrationContinue],
                              [[KeyLabelValue alloc]initWithLabel:@"Storage Pool Data Format" andValue:self.storagePoolDataFormat],
                              [[KeyLabelValue alloc]initWithLabel:@"Copy Storage Pool(s)" andValue:self.cpyStoragePools],
                              [[KeyLabelValue alloc]initWithLabel:@"Active Data Pool(s)" andValue:self.activeDataPools],
                              [[KeyLabelValue alloc]initWithLabel:@"Continue Copy on Error?" andValue:self.continueCopyOnError],
                              [[KeyLabelValue alloc]initWithLabel:@"CRC Data" andValue:self.cRCData],
                              [[KeyLabelValue alloc]initWithLabel:@"Reclamation Processes" andValue:[NSNumber numberWithUnsignedInteger:self.reclamationProcesses]],
                              [[KeyLabelValue alloc]initWithLabel:@"Offsite Recl. Limit" andValue:self.offsiteReclamationLimit],
                              [[KeyLabelValue alloc]initWithLabel:@"Reclamation Type" andValue:self.reclamationType],
                              [[KeyLabelValue alloc]initWithLabel:@"Overwrite Data" andValue:[NSNumber numberWithUnsignedInteger:self.shredCount]],
//                              TODO: wait for Herbert
//                              [[KeyLabelValue alloc]initWithLabel:@"Deduplicate Data" andValue:??],
//                              [[KeyLabelValue alloc]initWithLabel:@"Processes for Identifying Duplicates" andValue:??],
//                              [[KeyLabelValue alloc]initWithLabel:@"Duplicate Data Not Stored" andValue:??],
//                              [[KeyLabelValue alloc]initWithLabel:@"Autocopy Mode" andValue:??],
//                              [[KeyLabelValue alloc]initWithLabel:@"Contains data deduplicated by clients?" andValue:??],
                              nil];
    return result;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"storagePoolName" andLabel:@"Storage Pool Name"],
                              [[KeyLabelValue alloc] initWithKey:@"storagePoolType" andLabel:@"Storage Pool Type"],
                              [[KeyLabelValue alloc] initWithKey:@"deviceClassName" andLabel:@"Device Class Name"],
                              [[KeyLabelValue alloc] initWithKey:@"estimatedCapacity" andLabel:@"Estimated Capacity"],
                              [[KeyLabelValue alloc] initWithKey:@"pctUtil" andLabel:@"Pct Util"],
                              [[KeyLabelValue alloc] initWithKey:@"pctMigr" andLabel:@"Pct Migr"],
                              nil];
    return result;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    BOOL sortAscending = (sortDirection == SortDirectionAscending);
    
    NSSortDescriptor *baseDescriptor1 = [[NSSortDescriptor alloc] initWithKey:@"storagePoolName"
                                                                    ascending:sortAscending];
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];
    
    // ignore baseDiscriptor in current sort request
    if (key != @"storagePoolName") {
        [result addObject:currentDescriptor];
    }
    
    [result addObject:baseDescriptor1];
    
    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:OperationItemTypeStoragePool
                                                                                     andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    

    // only enabled actions
    result = [result filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"isHidden == NO"]];
    
    return result;
}

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeStoragePool;
}

@end
