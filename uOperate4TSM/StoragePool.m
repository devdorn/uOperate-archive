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
#import "SoftwareVersionRange.h"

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
                              [[KeyLabelValue alloc]initWithLabel:@"Pct Logical" andValue:self.pctLogical],
                              [[KeyLabelValue alloc]initWithLabel:@"Access" andValue:self.access],
                              [[KeyLabelValue alloc]initWithLabel:@"Description" andValue:self.storagePoolDescription],
                              [[KeyLabelValue alloc]initWithLabel:@"Migration in Progress?" andValue:self.migrationInProgess],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              [[KeyLabelValue alloc]initWithLabel:@"Storage Pool Data Format" andValue:self.storagePoolDataFormat],
                              [[KeyLabelValue alloc]initWithLabel:@"Copy Storage Pool(s)" andValue:self.cpyStoragePools],
                              [[KeyLabelValue alloc]initWithLabel:@"Active Data Pool(s)" andValue:self.activeDataPools],
                              [[KeyLabelValue alloc]initWithLabel:@"Continue Copy on Error?" andValue:                               [Common booleanToString:self.continueCopyOnError]],
                              [[KeyLabelValue alloc]initWithLabel:@"CRC Data" andValue:[Common booleanToString:self.cRCData]],
                              [[KeyLabelValue alloc]initWithLabel:@"Reclamation Processes" andValue:[NSNumber numberWithUnsignedInteger:self.reclamationProcesses]],
                              [[KeyLabelValue alloc]initWithLabel:@"Offsite Recl. Limit" andValue:self.offsiteReclamationLimit],
                              [[KeyLabelValue alloc]initWithLabel:@"Reclamation Type" andValue:self.reclamationType],
                              [[KeyLabelValue alloc]initWithLabel:@"Overwrite Data" andValue:[NSNumber numberWithUnsignedInteger:self.shredCount]],
                              nil];

    if ([self.storagePoolType isEqual:@"PRimary"]) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Pct Migr" andValue:self.pctMigr]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"High Mig Pct" andValue:[NSNumber numberWithUnsignedInteger:self.highMigPct]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Low Mig Pct" andValue:[NSNumber numberWithUnsignedInteger:self.lowMigPct]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Migration Processes" andValue:[NSNumber numberWithUnsignedInteger:self.migrationProcesses]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Next Storage Pool" andValue:self.nextStoragePool]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Max. Size Threshold" andValue:self.maximumSizeThreshold]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Migration Delay" andValue:[NSNumber numberWithUnsignedInteger:self.migrationDelay]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Migration Continue" andValue:[Common booleanToString:self.migrationContinue]]];
        
        
        if (self.deviceClassAccessStrategie == DeviceClassAccessStrategieSequential) {
            [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Reclaim Storage Pool" andValue:self.reclaimStoragePool]];
        }

        if ([SoftwareVersionRange isVersion:self.server.version inSoftwareVersionRange:[[SoftwareVersionRange alloc]initWithMinVersion:@"6.1"]]) {
            [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Deduplicate Data" andValue:[Common booleanToString:self.deDuplicateData]]];
             
             [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Processes for Identifying Duplicates" andValue:[NSNumber numberWithUnsignedInteger:self.identifyProcess]]];
//                              TODO: wait for Herbert
//                              [[KeyLabelValue alloc]initWithLabel:@"Duplicate Data Not Stored" andValue:??],

        }
        
        if ([SoftwareVersionRange isVersion:self.server.version inSoftwareVersionRange:[[SoftwareVersionRange alloc]initWithMinVersion:@"6.2"]]) {
             [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Autocopy Mode" andValue:self.autoCopy]];
//                              TODO: wait for Herbert
//                              [[KeyLabelValue alloc]initWithLabel:@"Contains data deduplicated by clients?" andValue:??],
        }
    }
    
    if (self.deviceClassAccessStrategie == DeviceClassAccessStrategieSequential) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Overflow Location" andValue:self.overflowLocation]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Collocate?" andValue:self.collocate]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Reclamation Threshold" andValue:[NSNumber numberWithUnsignedInteger:self.reclamationThreshold]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Max. Scratch Volumes" andValue:[NSNumber numberWithUnsignedInteger:self.maximumScratchVolumesAllowed]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Num. Scratch Volumes Used" andValue:[NSNumber numberWithUnsignedInteger:self.numberOfScratchColumesUsed]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Delay Period for Volume Reuse" andValue:[NSNumber numberWithUnsignedInteger:self.delayPeriodForVolumeReuse]]];
        
    }

    if (self.deviceClassAccessStrategie == DeviceClassAccessStrategieRandom) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Cache Migrated Files?" andValue:self.cache]];
        
    }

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
    
    if (!([operationItems count] > 0)) {
        return nil;
    }
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:OperationItemTypeStoragePool
                                                                                     andOperationItems:operationItems];
    
    StoragePool *currentItem = (StoragePool *) [operationItems objectAtIndex:0];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
//    // TODO: delete dummy code!!
//    // DUMMY!!!!
//    return result;

    NSString *backupName = @"BAckup STGpool";
    NSString *copyActiveDataName = @"COPY ACTIVEdata";
    NSString *migrateName = @"MIGrate STGpool";
    NSString *reclaimName = @"RECLaim STGpool";
    NSString *restoreName = @"RESTORE STGpool";
    NSString *updateName = @"UPDate STGpool";
    
    NSString *NETAPPDumpDataFormatName = @"NETAPPDump";
    NSString *CELERRADumpDataFormatName = @"CELERRADump";
    NSString *NDMPDumpDataFormatName = @"NDMPDump";
    NSString *NATiveDataFormatName = @"NATive";
    NSString *NONblockDataFormatName = @"NONblock";
    
    NSString *poolTypePrimary = @"PRimary";
    
    NSString *actionNameKey = @"name";
    
    OperationItemAction *updateStgPoolAction = [OperationItemActionsReader operationItemActionForName:updateName
                                                                                              inArray:result];

    BOOL updateable = NO;
    
    // hide actions if not Primary Storagepool
    if (!([Common string:currentItem.storagePoolType isEqualToString:poolTypePrimary])) {
        [OperationItemActionsReader hideOperationItemActions:result withValues:
         [NSArray arrayWithObjects:
          backupName,
          copyActiveDataName,
          migrateName,
          restoreName,
          nil] forKey:actionNameKey];
    }
    
    // hide actions if not a sequential Storagepool
    if (currentItem.deviceClassAccessStrategie != DeviceClassAccessStrategieSequential) {
        [OperationItemActionsReader hideOperationItemActions:result withValues:
         [NSArray arrayWithObjects:reclaimName,
          nil] forKey:actionNameKey];
    }
    
    // hide actions if not a random Storagepool
    if (!(currentItem.deviceClassAccessStrategie == DeviceClassAccessStrategieRandom
        && [Common string:currentItem.storagePoolType isEqualToString:poolTypePrimary])) {
        
        // update only for primary random
        [OperationItemActionsReader hideOperationItemActions:result withValues:
           [NSArray arrayWithObjects:updateName,
              nil] forKey:actionNameKey];

        updateable = NO;
    } else {
        updateable = YES;
    }
    
    // hide actions if wrong dataformat
    if ([Common string:currentItem.storagePoolDataFormat isEqualToString:NETAPPDumpDataFormatName]
        || [Common string:currentItem.storagePoolDataFormat isEqualToString:CELERRADumpDataFormatName]
        || [Common string:currentItem.storagePoolDataFormat isEqualToString:NDMPDumpDataFormatName]
        ) {
        
        [OperationItemActionsReader hideOperationItemActions:result withValues:
         [NSArray arrayWithObjects:
          copyActiveDataName,
          migrateName,
          reclaimName,
          nil] forKey:actionNameKey];
    }
    
    // hide properties if wrong format
    if (!([Common string:currentItem.storagePoolDataFormat isEqualToString:NATiveDataFormatName]
        || [Common string:currentItem.storagePoolDataFormat isEqualToString:NONblockDataFormatName])
        ) {
        [updateStgPoolAction operationItemActionParameterForName:@"ACTIVEDATApools"].hidden = YES;
    }

    // not deviceclass file
    if (!([Common string:currentItem.deviceClassName isEqualToString:@"FILE"])) {
        [updateStgPoolAction operationItemActionParameterForName:@"DEDUPlicate"].hidden = YES;
    }
    
    // deviceclass centera
     if (([Common string:currentItem.deviceClassName isEqualToString:@"CENTERA"])) {
         
         // hide actions for deviceclass centera
         [OperationItemActionsReader hideOperationItemActions:result withValues:
          [NSArray arrayWithObjects:
           backupName,
           copyActiveDataName,
           migrateName,
           reclaimName,
           restoreName,
           nil] forKey:actionNameKey];
     }

    //
    // hide properties for update storage pool for different pooltypes
    //

    // primary random access:
    if (([Common string:currentItem.storagePoolType isEqualToString:poolTypePrimary])
        && currentItem.deviceClassAccessStrategie == DeviceClassAccessStrategieRandom) {
    
        // TODO: fill fields!
        [OperationItemActionsReader
         hideOperationItemActionParametersFromOperationItemAction:updateStgPoolAction
         except:[NSArray arrayWithObjects:
                 @"DESCription",
                 @"ACCess",
                 @"MAXSIze",
                 @"CRCData",
                 @"NEXTstgpool",
                 @"HIghmig",
                 @"LOwmig",
                 @"MIGPRocess",
                 @"MIGDelay",
                 @"MIGContinue",
                 @"COPYSTGpools",
                 @"AUTOCopy",
                 @"COPYContinue",
                 @"ACTIVEDATApools",
                 @"SHRED",
                 nil]];
    }
    
    // primary seq. access:
    if (([Common string:currentItem.storagePoolType isEqualToString:poolTypePrimary])
        && currentItem.deviceClassAccessStrategie == DeviceClassAccessStrategieSequential) {
        
        // >> hide primary seq. access fields if dataformat...
        if ([Common string:currentItem.storagePoolDataFormat isEqualToString:NETAPPDumpDataFormatName]
            || [Common string:currentItem.storagePoolDataFormat isEqualToString:CELERRADumpDataFormatName]
            || [Common string:currentItem.storagePoolDataFormat isEqualToString:NDMPDumpDataFormatName]
            ) {
            
            // visible should be only
            // DESCRIPTION, ACCESS, COLLOCATE, MAXSCRATCH und REUSEDELAY
            [OperationItemActionsReader
             hideOperationItemActionParametersFromOperationItemAction:updateStgPoolAction
             except:[NSArray arrayWithObjects:
                     @"DESCription",
                     @"ACCess",
                     @"COLlocate",
                     @"MAXSCRatch",
                     @"REUSEdelay",
                     nil]];

        } else {
            if (([Common string:currentItem.deviceClassName isEqualToString:@"CENTERA"])) {
                [OperationItemActionsReader
                 hideOperationItemActionParametersFromOperationItemAction:updateStgPoolAction
                 except:[NSArray arrayWithObjects:
                         @"DESCription",
                         @"ACCess",
                         @"CRCData",
                         @"COLlocate",
                         @"AUTOCopy",
                         @"COPYContinue",
                         @"ACTIVEDATApools",
                         @"DEDUPlicate",
                         @"IDENTIFYPRocess",
                         nil]];
            } else {
                [OperationItemActionsReader
                 hideOperationItemActionParametersFromOperationItemAction:updateStgPoolAction
                 except:[NSArray arrayWithObjects:
                         @"DESCription",
                         @"ACCess",
                         @"MAXSIze",
                         @"CRCData",
                         @"NEXTstgpool",
                         @"HIghmig",
                         @"LOwmig",
                         @"REClaim",
                         @"RECLAIMProcess",
                         @"RECLAIMSTGpool",
                         @"COLlocate",
                         @"MAXSCRatch",
                         @"REUSEdelay",
                         @"OVFLOcation",
                         @"MIGPRocess",
                         @"MIGDelay",
                         @"MIGContinue",
                         @"COPYSTGpools",
                         @"AUTOCopy",
                         @"COPYContinue",
                         @"ACTIVEDATApools",
                         @"DEDUPlicate",
                         @"IDENTIFYPRocess",
                         nil]];
            }
        }
    }
    
    // copy AND ActiveData types:
    if (([Common string:currentItem.storagePoolType isEqualToString:@"COpy"])
        || [Common string:currentItem.storagePoolType isEqualToString:@"ACTIVEdata"]) {

        [OperationItemActionsReader
         hideOperationItemActionParametersFromOperationItemAction:updateStgPoolAction
         except:[NSArray arrayWithObjects:
                 @"DESCription",
                 @"ACCess",
                 @"CRCData",
                 @"REClaim",
                 @"RECLAIMProcess",
                 @"OFFSITERECLAIMLimit",
                 @"COLlocate",
                 @"MAXSCRatch",
                 @"REUSEdelay",
                 @"OVFLOcation",
                 @"DEDUPlicate",
                 @"IDENTIFYPRocess",
                 nil]];
        if (([Common string:currentItem.deviceClassName isEqualToString:@"FILE"])) {
            [updateStgPoolAction operationItemActionParameterForName:@"DEDUPlicate"].hidden = YES;
        }
    }
    
    
    // hide parameter values

    // for seqeuntial StgPools
    if (!currentItem.deviceClassAccessStrategie == DeviceClassAccessStrategieSequential) {
        // Backup
        OperationItemAction *backupStgPoolAction = [OperationItemActionsReader operationItemActionForName:backupName
                                                                                                  inArray:result];
        [OperationItemActionsReader hideOperationItemActionsParameterValues:[NSArray arrayWithObject:@"VOLumesonly"] fromOperationItemActionParameter:[backupStgPoolAction operationItemActionParameterForName:@"Preview"]];
        
        // copy
        OperationItemAction *copyActiveDataStgPoolAction = [OperationItemActionsReader operationItemActionForName:copyActiveDataName inArray:result];
        
        // Parameter "Preview" no VOLumesonly
        [OperationItemActionsReader hideOperationItemActionsParameterValues:[NSArray arrayWithObject:@"VOLumesonly"] fromOperationItemActionParameter:[copyActiveDataStgPoolAction operationItemActionParameterForName:@"Preview"]];
    }
    
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"isHidden == NO"]];
    
    return result;
}

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeStoragePool;
}

@end
