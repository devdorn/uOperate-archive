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
    // define (20201)
    // Update (20202)
    // Audit (20203)
    // Delete (20204)
    // Resore (20205)
    // MOVe Data (20206)
    // online (20207)
    // offline (20208)

    // storagePool Name and volume name ??
    if (operationItemAction.identifier == 20203) {
        return [NSString stringWithFormat:@"%@ %@",
                [Common stringWithSpacesQuoted:self.storagePoolName],
                [Common stringWithSpacesQuoted:self.volumeName]];
    }
    // only volumeName
    return [Common stringWithSpacesQuoted:self.volumeName];
}


- (OperationItemType)operationItemType {
    return [StoragePoolVolume operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    
    
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"StgPool Name" andValue:self.storagePoolName]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Volume Name" andValue:self.volumeName]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Device Class Name" andValue:self.deviceClassName]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Estimated Capacity" andValue:self.estimatedCapacity]];
    
    if ([Common string:self.deviceClassName isEqualToString:@"3592"]) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Scaled Capacity Applied" andValue:[NSNumber numberWithInt:self.scaledCapacityApplied]]];
    }
    
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Pct Util" andValue:self.pctUtil]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Volume Status" andValue:self.volumeStatus]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Access" andValue:self.access]];
    
    if (self.storagePool.deviceClassAccessStrategie == DeviceClassAccessStrategieSequential) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Pct. Reclaimable Space" andValue:self.pctReclaimableSpace]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Scratch Volume?" andValue:self.scratchVolume]];
    }
    
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"In Error State?" andValue:self.errorState]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Number of Writable Sides" andValue:[NSNumber numberWithInt:self.numberOfWritableSides]]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Number of Times Mounted" andValue:[NSNumber numberWithInt:self.numberOfTimesMounted]]];
    if (self.storagePool.deviceClassAccessStrategie == DeviceClassAccessStrategieSequential) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Write Pass Number" andValue:[NSNumber numberWithInt:self.writePassNumber]]];
    }
    
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Approx. Date Last Written" andValue:self.dateLastWritten]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Approx. Date Last Read" andValue:self.dateLastRead]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Date Became Pending" andValue:self.dateBecamePending]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Number of Write Errors" andValue:[NSNumber numberWithInt:self.numberOfWriteErrors]]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Number of Read Errors" andValue:[NSNumber numberWithInt:self.numberOfReadErrors]]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Volume Location" andValue:self.volumeLocation]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Volume is MVS Lanfree Capable" andValue:self.mvsLanfreeCapable]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy]];
    
    if (self.storagePool.deviceClassAccessStrategie == DeviceClassAccessStrategieSequential
        && [Common string:self.storagePool.reclamationType isEqualToString:@"SNAPlock"]) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Begin Reclaim Period" andValue:self.beginReclaimPeriod]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"End Reclaim Period" andValue:self.endReclaimPeriod]];
    }

    if ([Common string:self.deviceClassName isEqualToString:@"LTO"]
        || [Common string:self.deviceClassName isEqualToString:@"3592"]) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Drive Encryption Key Manager" andValue:self.driveEncryptionKeyManager]];
    }
    return result;
}

#pragma mark - Filter

+ (NSArray *)entityFilterProperties {
    NSMutableArray *filterProperties = [[NSMutableArray alloc] init];
    
    ListFilterProperty *statusFilter = [[ListFilterProperty alloc]
                                        initWithName:@"volumeStatus"
                                        filterValue:nil
                                        andPossibleFilterValues:[[NSMutableArray alloc]
                                                                 initWithObjects:
                                                                 [[PossibleFilterValue alloc] initWithTitle:@"ONline" filterValue:@"ONLINE"],
                                                                 [[PossibleFilterValue alloc] initWithTitle:@"OFfline" filterValue:@"OFFLINE"],
                                                                 [[PossibleFilterValue alloc] initWithTitle:@"EMPty" filterValue:@"EMPTY"],
                                                                 [[PossibleFilterValue alloc] initWithTitle:@"PENding" filterValue:@"PENDING"],
                                                                 [[PossibleFilterValue alloc] initWithTitle:@"FILling" filterValue:@"FILING"],
                                                                 [[PossibleFilterValue alloc] initWithTitle:@"FULl" filterValue:@"FULL"], nil]];
    statusFilter.title = @"Status";
    statusFilter.multiselect = YES;
    
    [filterProperties addObject:statusFilter];
    
    ListFilterProperty *accessFilter = [[ListFilterProperty alloc]
                                        initWithName:@"access"
                                        filterValue:nil
                                        andPossibleFilterValues:[[NSMutableArray alloc]
                                                                 initWithObjects:
                                                                 [[PossibleFilterValue alloc] initWithTitle:@"READWrite" filterValue:@"READWRITE"],
                                                                 [[PossibleFilterValue alloc] initWithTitle:@"READOnly" filterValue:@"READONLY"],
                                                                 [[PossibleFilterValue alloc] initWithTitle:@"UNAvailable" filterValue:@"UNAVAILABLE"],
                                                                 [[PossibleFilterValue alloc] initWithTitle:@"OFfsite" filterValue:@"OFFSITE"],
                                                                 [[PossibleFilterValue alloc] initWithTitle:@"DEStroyed" filterValue:@"DESTROYED"], nil]];
    accessFilter.title = @"Access";
    accessFilter.multiselect = YES;
    
    [filterProperties addObject:accessFilter];
    
    return filterProperties;
}

#pragma mark - Sort

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"volumeName" andLabel:@"Volume Name"],
                              [[KeyLabelValue alloc] initWithKey:@"volumeStatus" andLabel:@"Status"],
                              [[KeyLabelValue alloc] initWithKey:@"deviceClassName" andLabel:@"Device Class Name"],
                              nil];
    return result;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    BOOL sortAscending = (sortDirection == SortDirectionAscending);
    
    NSSortDescriptor *baseDescriptor1 = [[NSSortDescriptor alloc] initWithKey:@"volumeName"
                                                                    ascending:sortAscending];
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];
    
    // ignore baseDiscriptor in current sort request
    if (![key isEqual: @"volumeName"]) {
        [result addObject:currentDescriptor];
    }
    
    [result addObject:baseDescriptor1];
    
    return result;

}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems withStoragePool:(StoragePool *)storagePool andVersion:(NSString *)version {
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:StoragePoolVolume.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    // check item dependent actions
    OperationItemAction *defineVolumeLibraryAction = [OperationItemActionsReader operationItemActionForName:@"DEFine Volume"
                                                                                                    inArray:result];
    OperationItemActionParameter *volumeNameParameter = [defineVolumeLibraryAction operationItemActionParameterForName:@"volume_name"];
    
    NSString *actionNameKey = @"name";
    
    NSString *NATiveDataFormatName = @"NATive";
    NSString *NONblockDataFormatName = @"NONblock";

    NSString *poolTypePrimary = @"PRimary";
    NSString *poolTypeCopy = @"COpy";
    
    if (operationItems.count == 0) {
        //
        // only "Define" - Action!
        //
        [OperationItemActionsReader hideOperationItemActions:result exceptName:defineVolumeLibraryAction.name];
        
        // dummy!!!
        //volumeNameParameter.validationExpressions = nil;
        
        // Dynamic validationExpression!!
        /*
         <array>
         <!-- DISK, FILE-->
         <string><![CDATA[^(/)?([^/\0]+(/)?)+$]]></string>
         <!-- CARTRIDGE -->
         <string><![CDATA[[A-Z][A-Z0-9]{0,5}]]></string>
         <!-- OPTICAL, WORM -->
         <string><![CDATA[[A-Z][A-Z0-9]{0,31}]]></string>
         <!-- REMOVABLEFILE -->
         <string><![CDATA[[A-Z][A-Z0-9]{0,5}]]></string>
         <!-- TAPE -->
         <string><![CDATA[[A-Z][A-Z0-9]{0,31}]]></string>
         </array>
         */
        
        // all volumes have the same deviceclass as the pool, so we check the pool deviceclass
        if (volumeNameParameter.validationExpressions.count == 5) {
            if ([Common string:storagePool.deviceClassName isEqualToString:@"DISK"]
                || [Common string:storagePool.deviceClassName isEqualToString:@"FILE"]) {
                volumeNameParameter.validationExpressions = @[[volumeNameParameter.validationExpressions objectAtIndex:0]];
            } else if ([Common string:storagePool.deviceClassName isEqualToString:@"CARTRIDGE"]) {
                volumeNameParameter.validationExpressions = @[[volumeNameParameter.validationExpressions objectAtIndex:1]];
            } else if ([Common string:storagePool.deviceClassName isEqualToString:@"OPTICAL"]
                       || [Common string:storagePool.deviceClassName isEqualToString:@"WORM"]) {
                volumeNameParameter.validationExpressions = @[[volumeNameParameter.validationExpressions objectAtIndex:2]];
            } else if ([Common string:storagePool.deviceClassName isEqualToString:@"REMOVABLEFILE"]) {
                volumeNameParameter.validationExpressions = @[[volumeNameParameter.validationExpressions objectAtIndex:3]];
            } else {
                volumeNameParameter.validationExpressions = @[[volumeNameParameter.validationExpressions objectAtIndex:4]];
            }
        }
        
        if (![Common string:storagePool.storagePoolType isEqualToString:poolTypeCopy]) {
            // UNAVailable  only for copy stgpool
            OperationItemActionParameter *access = [defineVolumeLibraryAction operationItemActionParameterForName:@"ACCess"];
            [OperationItemActionsReader hideOperationItemActionParameterValues:@[@"UNAVailable"]
                                               fromOperationItemActionParameter:access];
        }
        
        if ([Common string:storagePool.deviceClassName isEqualToString:@"DISK"]
            || [Common string:storagePool.deviceClassName isEqualToString:@"FILE"]) {

            OperationItemActionParameter *formatsize = [defineVolumeLibraryAction operationItemActionParameterForName:@"Formatsize"];
            formatsize.required = YES;
            
        } else {
            OperationItemActionParameter *numberofvolumes = [defineVolumeLibraryAction operationItemActionParameterForName:@"Numberofvolumes"];
            numberofvolumes.hidden = YES;
        }
        
        if (!(storagePool.deviceClassAccessStrategie == DeviceClassAccessStrategieSequential)) {
            OperationItemActionParameter *location = [defineVolumeLibraryAction operationItemActionParameterForName:@"Location"];
            location.hidden = YES;
        }
        
    } else {
        defineVolumeLibraryAction.hidden = YES;
        //
        // all other actions
        //
        
        // not for recl.Type SNAPlock
        if (([Common string:storagePool.reclamationType isEqualToString:@"SNAPlock"])) {
            [OperationItemActionsReader hideOperationItemActions:result withValues:
             [NSArray arrayWithObjects:
              @"DEFine Volume",
              nil] forKey:actionNameKey];
        }
        
        // not for data format native and nonblock
        if (([Common string:storagePool.storagePoolDataFormat isEqualToString:NATiveDataFormatName]
             || [Common string:storagePool.storagePoolDataFormat isEqualToString:NONblockDataFormatName])) {
            [OperationItemActionsReader operationItemActionForName:@"AUDit Volume" inArray:result].hidden = NO;
        } else {
            [OperationItemActionsReader operationItemActionForName:@"AUDit Volume" inArray:result].hidden = YES;
        }
        
        // only for Primary Storagepools
        if (![Common string:storagePool.storagePoolType isEqualToString:poolTypePrimary]) {
            [OperationItemActionsReader operationItemActionForName:@"MOVe Data" inArray:result].hidden = YES;
        }
        
        // only for Primary random access Storagepools
        if (!
            ([Common string:storagePool.storagePoolType isEqualToString:poolTypePrimary]
             && storagePool.deviceClassAccessStrategie == DeviceClassAccessStrategieRandom)
            ) {
            [OperationItemActionsReader operationItemActionForName:@"VARy ONline" inArray:result].hidden = YES;
            [OperationItemActionsReader operationItemActionForName:@"VARy OFFline" inArray:result].hidden = YES;
        }
        
        // Update Volume checks
        OperationItemAction *updateVolumeLibraryAction = [OperationItemActionsReader operationItemActionForName:@"UPDate Volume"
                                                          inArray:result];
        
        OperationItemActionParameter *updateAccessParam  = [updateVolumeLibraryAction operationItemActionParameterForName:@"ACCess"];                                                                                               
        
        if (![Common string:storagePool.storagePoolType isEqualToString:poolTypePrimary]) {
            [OperationItemActionsReader hideOperationItemActionParameterValues:@[@"UNAVailable"] fromOperationItemActionParameter:updateAccessParam];
        }
        
        if (![Common string:storagePool.storagePoolDataFormat isEqualToString:poolTypeCopy]) {
            [OperationItemActionsReader hideOperationItemActionParameterValues:@[@"DEStroyed"] fromOperationItemActionParameter:updateAccessParam];
        }
        
        // not for Centera
        if (([Common string:storagePool.deviceClassName isEqualToString:@"CENTERA"])) {
            [OperationItemActionsReader hideOperationItemActions:result withValues:
             [NSArray arrayWithObjects:
              @"DEFine Volume",
              @"RESTORE Volume",
              @"MOVe Data",
              nil] forKey:actionNameKey];
        }
    }

    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeStoragePoolVolume;
}

@end
