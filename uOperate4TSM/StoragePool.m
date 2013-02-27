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
#import "ListFilterProperty.h"

@implementation StoragePool

- (void)setStoragePoolName:(NSString *)storagePoolName {
    _storagePoolName = storagePoolName;
    self.title = storagePoolName;
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    return [Common stringWithSpacesQuoted:self.storagePoolName];
}

- (OperationItemType)operationItemType {
    return [StoragePool operationItemTypeForClass];
}

- (BOOL)isMinVersion:(NSString *)versionString {
   return [SoftwareVersionRange isVersion:self.server.version
                   inSoftwareVersionRange:[[SoftwareVersionRange alloc]initWithMinVersion:versionString]];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    BOOL isPrimary = [self.storagePoolType isEqual:@"PRimary"];
    BOOL isSequential = self.deviceClassAccessStrategie == DeviceClassAccessStrategieSequential;
    BOOL isRandom = self.deviceClassAccessStrategie == DeviceClassAccessStrategieRandom;
    
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"StgPool Name" andValue:self.storagePoolName]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"StgPool Type" andValue:self.storagePoolType]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Device Class Name" andValue:self.deviceClassName]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Est. Capacity" andValue:self.estimatedCapacity]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Space Trigger Util" andValue:self.spaceTriggerUtil]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Pct Util" andValue:self.pctUtil]];
    
    if (isPrimary) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Pct Migr" andValue:self.pctMigr]];
    }
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Pct Logical" andValue:self.pctLogical]];

    if (isPrimary) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"High Mig Pct" andValue:[NSNumber numberWithUnsignedInteger:self.highMigPct]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Low Mig Pct" andValue:[NSNumber numberWithUnsignedInteger:self.lowMigPct]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Migr Processes" andValue:[NSNumber numberWithUnsignedInteger:self.migrationProcesses]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Next StgPool" andValue:self.nextStoragePool]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Max. Size Threshold" andValue:self.maximumSizeThreshold]];
    }
    
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Access" andValue:self.access]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Description" andValue:self.storagePoolDescription]];
    
    if (isSequential) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Overflow Location" andValue:self.overflowLocation]];
    }
    
    if (isRandom) {
      [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Cache Migr. Files?" andValue:self.cache]];
    }
    
    if (isSequential) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Collocate?" andValue:self.collocate]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Recl. Threshold" andValue:[NSNumber numberWithUnsignedInteger:self.reclamationThreshold]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Max. Scratch Volumes" andValue:[NSNumber numberWithUnsignedInteger:self.maximumScratchVolumesAllowed]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Num. Scratch Volumes Used" andValue:[NSNumber numberWithUnsignedInteger:self.numberOfScratchVolumesUsed]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Delay for Vol. Reuse" andValue:[NSNumber numberWithUnsignedInteger:self.delayPeriodForVolumeReuse]]];
    }

    if (isPrimary) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Migr. in Progress?" andValue:self.migrationInProgess]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Amount Migr. (MB)" andValue:self.amountMigrated]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Elapsed Migr. Time (sec.)" andValue:[NSNumber numberWithUnsignedInteger:self.elapsedMigrationTime]]];
    }
    
    if (isSequential) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Recl. in Progress?" andValue:self.reclamationInProgress]];
        if (isPrimary) {
            [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Recl. StgPool" andValue:self.reclaimStoragePool]];
        }
    }
    
    if (isPrimary) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Migr. Delay" andValue:[NSNumber numberWithUnsignedInteger:self.migrationDelay]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Migr. Continue" andValue:[Common booleanToString:self.migrationContinue]]];
    }
    
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Data Format" andValue:self.storagePoolDataFormat]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Copy StgPool(s)" andValue:self.cpyStoragePools]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Active Data Pool(s)" andValue:self.activeDataPools]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Continue Copy on Error?" andValue:                               [Common booleanToString:self.continueCopyOnError]]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"CRC Data" andValue:[Common booleanToString:self.cRCData]]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Recl. Processes" andValue:[NSNumber numberWithUnsignedInteger:self.reclamationProcesses]]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Offsite Recl. Limit" andValue:self.offsiteReclamationLimit]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Recl. Type" andValue:self.reclamationType]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Overwrite Data" andValue:[NSNumber numberWithUnsignedInteger:self.shredCount]]];
   
    if ([self isMinVersion:@"6.1"]) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Deduplicate Data" andValue:[Common booleanToString:self.deDuplicateData]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Proc. f. Identifying Duplic." andValue:[NSNumber numberWithUnsignedInteger:self.identifyProcess]]];
//                              TODO: wait for Herbert
//                              [[KeyLabelValue alloc]initWithLabel:@"Duplicate Data Not Stored" andValue:??],
        
    }

    if ([self isMinVersion:@"6.2"]) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Autocopy Mode" andValue:self.autoCopy]];
//                              TODO: wait for Herbert
//                              [[KeyLabelValue alloc]initWithLabel:@"Contains data deduplicated by clients?" andValue:??],
    }

    
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate]];
    
    return result;
}

#pragma mark - Sort

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"storagePoolName" andLabel:@"StgPool Name"],
                              [[KeyLabelValue alloc] initWithKey:@"storagePoolType" andLabel:@"StgPool Type"],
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
    if (![key isEqual: @"storagePoolName"]) {
        [result addObject:currentDescriptor];
    }
    
    [result addObject:baseDescriptor1];
    
    return result;
}


#pragma mark - Filter

+ (NSArray *)entityFilterProperties {
    NSMutableArray *filterProperties = [[NSMutableArray alloc] init];
    
    ListFilterProperty *statusFilter = [[ListFilterProperty alloc] initWithName:@"storagePoolType"
                                                                    filterValue:nil
                                                        andPossibleFilterValues:[[NSMutableArray alloc] initWithObjects:                                                                                                             [[PossibleFilterValue alloc] initWithTitle:@"PRimary" filterValue:@"PRIMARY"],
                                                            [[PossibleFilterValue alloc] initWithTitle:@"COpy" filterValue:@"COPY"],
                                                            [[PossibleFilterValue alloc] initWithTitle:@"ACTIVEdata" filterValue:@"ACTIVEDATA"], nil]];
    statusFilter.title = @"Pool type";
    statusFilter.multiselect = YES;
    
    [filterProperties addObject:statusFilter];
    
    return filterProperties;
}


#pragma mark - Actions

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
    if (!([operationItems count] > 0)) {
        return nil;
    }
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:StoragePool.operationItemTypeForClass
                                                                                     andOperationItems:operationItems];
    
    StoragePool *currentItem = (StoragePool *) [operationItems objectAtIndex:0];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    NSString *backupName = @"BAckup STGpool";
    NSString *copyActiveDataName = @"COPY ACTIVEdata";
    NSString *migrateName = @"MIGrate STGpool";
    NSString *reclaimName = @"RECLaim STGpool";
    NSString *restoreName = @"RESTORE STGpool";
    NSString *updateName = @"UPDate STGpool";
    
    NSString *NETAPPDumpDataFormatName = @"NETAPPDump";
    NSString *CELERADumpDataFormatName = @"CELERADump";
    NSString *NDMPDumpDataFormatName = @"NDMPDump";
    NSString *NATiveDataFormatName = @"NATive";
    NSString *NONblockDataFormatName = @"NONblock";
    
    NSString *poolTypePrimary = @"PRimary";
    
    NSString *actionNameKey = @"name";
    
    OperationItemAction *updateStgPoolAction = [OperationItemActionsReader operationItemActionForName:updateName
                                                                                              inArray:result];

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
    
        
    // hide actions if wrong dataformat
    if ([Common string:currentItem.storagePoolDataFormat isEqualToString:NETAPPDumpDataFormatName]
        || [Common string:currentItem.storagePoolDataFormat isEqualToString:CELERADumpDataFormatName]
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
    // hide properties for update StgPool for different pooltypes
    //

    // primary random access:
    if (([Common string:currentItem.storagePoolType isEqualToString:poolTypePrimary])
        && currentItem.deviceClassAccessStrategie == DeviceClassAccessStrategieRandom) {
    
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
            || [Common string:currentItem.storagePoolDataFormat isEqualToString:CELERADumpDataFormatName]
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
        if ((![Common string:currentItem.deviceClassName isEqualToString:@"FILE"])) {
            [updateStgPoolAction operationItemActionParameterForName:@"DEDUPlicate"].hidden = YES;
        } else {
            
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
