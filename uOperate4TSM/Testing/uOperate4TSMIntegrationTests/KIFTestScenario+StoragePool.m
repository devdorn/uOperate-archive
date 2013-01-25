//
//  KIFTestScenario+StoragePool.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "KIFTestScenario+StoragePool.h"
#import "KIFTestStep+StoragePool.h"
#import "Enumerations.h"
#import "TestHelper.h"
#import "KIFTestStep+Common.h"

@implementation KIFTestScenario (StoragePool)

// possible actions
/*
 backup storagepool
 copy active data
 migrate storagepool
 reclaim storagepool
 rename storagepool
 restore storagepool
 update storagepool
 */

NSString *backupLabel = @"backup storagepool";
NSString *copyLabel = @"copy active data";
NSString *migrateLabel = @"migrate storagepool";
NSString *reclaimLabel = @"reclaim storagepool";
NSString *renameLabel = @"rename storagepool";
NSString *restoreLabel = @"restore storagepool";
NSString *updateLabel = @"update storagepool";


+ (id)storagePoolScenarioToTestPropertiesForAction:(NSString *)actionName withOperationItem:(NSString *)itemId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test Properties for Action %@ and Item %@",actionName, itemId]];
    
    KIFTestStep *wrapper = [KIFTestStep stepWithDescription:@"wrapper" executionBlock:^(KIFTestStep *step, NSError **error) {
        
        NSDictionary *values = [TestHelper accessabilityElementValuesForLabel:itemId];
        NSMutableArray *steps = [[NSMutableArray alloc] init];
        
        NSString *pooltype = [values objectForKey:@"storagePoolType"];
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item pooltype '%@'", pooltype]]];
        
        DeviceClassAccessStrategie accessStrategy = [[values objectForKey:@"deviceClassAccessStrategie"] integerValue];
        
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item AccessStrategy %@ %u",
                                                               ((accessStrategy == DeviceClassAccessStrategieSequential) ? @"S" : @"R"), accessStrategy]]];
        
        NSString *poolFormat = [values objectForKey:@"storagePoolDataFormat"];
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item poolformat '%@'", poolFormat]]];
        
        NSString *deviceClass = [values objectForKey:@"deviceClassName"];
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item deviceClass '%@'", deviceClass]]];
        
        
        // select item
        [steps addObject:[KIFTestStep stepToWaitForTappableViewWithAccessibilityLabel:itemId]];
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
        
        // open action sheet
        [steps addObjectsFromArray:[KIFTestStep stepsToOpenActionSheet]];
        
        // open properties window
        [steps addObjectsFromArray:[KIFTestStep stepsToOpenActionPropertiesForAction:actionName]];
        
        // run the differend tests
        if ([Common string:actionName isEqualToString:backupLabel]) {
            [steps addObjectsFromArray:[KIFTestStep storagePoolStepsToEnsureBackupParameterAndValuesForAccessStrategie:accessStrategy]];
        }

        if ([Common string:actionName isEqualToString:copyLabel]) {
            [steps addObjectsFromArray:[KIFTestStep storagePoolStepsToEnsureCopyParameterAndValuesForAccessStrategie:accessStrategy]];
        }

        if ([Common string:actionName isEqualToString:restoreLabel]) {
            [steps addObjectsFromArray:[KIFTestStep storagePoolStepsToEnsureRestoreParameterAndValues]];
        }
        
        if ([Common string:actionName isEqualToString:updateLabel]) {
            [steps addObjectsFromArray:[KIFTestStep storagePoolStepsToEnsureUpdateParameterAndValuesForPooltype:pooltype accessStrategie:accessStrategy deviceClassName:deviceClass andPoolFormat:poolFormat]];
        }
        
        // since we don't have all parameters jet to execute and we don't want to save the values > cancel the dialog when finished
        [steps addObject:[KIFTestStep stepToCancelParameterEditing]];
        
        // de-select item
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];

        [scenario addStepsFromArray:steps];

        return KIFTestStepResultSuccess;
    }];
    
    [scenario addStep:wrapper];
    
    return scenario;
}



+ (id)storagePoolScenarioToTestDependentActionsWithOperationItem:(NSString *)itemId{
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test type/devclass/dataformat dependent actions for storagePool item %@", itemId]];

    KIFTestStep *wrapper = [KIFTestStep stepWithDescription:@"wrapper" executionBlock:^(KIFTestStep *step, NSError **error)
    {
        NSMutableArray *steps = [[NSMutableArray alloc] init];

        NSDictionary *values = [TestHelper accessabilityElementValuesForLabel:itemId];
    
        NSString *pooltype = [values objectForKey:@"storagePoolType"];
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item pooltype '%@'", pooltype]]];
        
        DeviceClassAccessStrategie accessStrategy = [[values objectForKey:@"deviceClassAccessStrategie"] integerValue];
        
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item AccessStrategy %@ %u",
                                                               ((accessStrategy == DeviceClassAccessStrategieSequential) ? @"S" : @"R"), accessStrategy]]];

        NSString *poolFormat = [values objectForKey:@"storagePoolDataFormat"];
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item poolformat '%@'", poolFormat]]];
        
        NSString *deviceClass = [values objectForKey:@"deviceClassName"];
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item deviceClass '%@'", deviceClass]]];

        // select item
        [steps addObject:[KIFTestStep stepToWaitForTappableViewWithAccessibilityLabel:itemId]];
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
        
        // open action sheet
        [steps addObjectsFromArray:[KIFTestStep stepsToOpenActionSheet]];
        
        // backup
        if ([Common string:pooltype isEqualToString:@"PRimary"]
            && ![Common string:deviceClass isEqualToString:@"CENTERA"]) {
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:backupLabel]];
        } else {
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:backupLabel]];
        }
        
        // copy
        if ([Common string:pooltype isEqualToString:@"PRimary"]
            && ![Common string:deviceClass isEqualToString:@"CENTERA"]
            && ([Common string:poolFormat isEqualToString:@"NATIVE"]
                || [Common string:poolFormat isEqualToString:@"NONBLOCK"])) {
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:copyLabel]];
        } else {
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:copyLabel]];
        }
        
        // migrate
        if ([Common string:pooltype isEqualToString:@"PRimary"]
            && ![Common string:deviceClass isEqualToString:@"CENTERA"]
            && ![Common string:poolFormat isEqualToString:@"NETAPPDUMP"]
            && ![Common string:poolFormat isEqualToString:@"CELERADUMP"]
            && ![Common string:poolFormat isEqualToString:@"NDMPDUMP"]
            ) {
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:migrateLabel]];
        } else {
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:migrateLabel]];
        }
        
        // reclaim
        if (accessStrategy == DeviceClassAccessStrategieSequential
            && ![Common string:deviceClass isEqualToString:@"CENTERA"]
            && ![Common string:poolFormat isEqualToString:@"NETAPPDUMP"]
            && ![Common string:poolFormat isEqualToString:@"CELERADUMP"]
            && ![Common string:poolFormat isEqualToString:@"NDMPDUMP"]
            ) {
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:reclaimLabel]];
        } else {
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:reclaimLabel]];
        }
        
        // rename
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:renameLabel]];
        
        // restore
        if ([Common string:pooltype isEqualToString:@"PRimary"]
            && ![Common string:deviceClass isEqualToString:@"CENTERA"]
            ) {
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:restoreLabel]];
        } else {
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:restoreLabel]];
        }
        
        // update
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:updateLabel]];

        // close actionsheet
        [steps addObjectsFromArray:[KIFTestStep stepsToCloseActionSheet]];
        // de-select item
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
        
        [scenario addStepsFromArray:steps];
        
        return KIFTestStepResultSuccess;
    }];
    
    [scenario addStep:wrapper];
    
    return scenario;
}


+ (id)storagePoolScenarioToTestDetailLabelsForItem:(NSString *)itemId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test detail labels for itemId %@", itemId]];
    
    KIFTestStep *wrapper = [KIFTestStep stepWithDescription:@"wrapper" executionBlock:^(KIFTestStep *step, NSError **error) {
        
        NSMutableArray *steps = [[NSMutableArray alloc] init];

        NSDictionary *values = [TestHelper accessabilityElementValuesForLabel:itemId];
        
        NSString *pooltype = [values objectForKey:@"storagePoolType"];
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item pooltype '%@'", pooltype]]];
        
        DeviceClassAccessStrategie accessStrategy = [[values objectForKey:@"deviceClassAccessStrategie"] integerValue];
        
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item AccessStrategy %@ %u",
                                                               ((accessStrategy == DeviceClassAccessStrategieSequential) ? @"S" : @"R"), accessStrategy]]];
        
        // select item
        [steps addObject:[KIFTestStep stepToWaitForTappableViewWithAccessibilityLabel:itemId]];
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
        
        // select detail
        NSString *infoLabel = [NSString stringWithFormat:@"Info for %@", itemId];
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:infoLabel]];
        
        // only Pooltype=Primary
        if ([Common string:pooltype isEqualToString:@"PRimary"]) {
            //Pct Migr
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Pct Migr"]]];
            // High Mig Pct
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"High Mig Pct"]]];
            // Low Mig Pct
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Low Mig Pct"]]];
            // Migration Processes
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Migr Processes"]]];
            // Next Storage Pool
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Next StgPool"]]];
            // Maximum Size Threshold
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Max. Size Threshold"]]];
            // Migration in Progress?
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Migr. in Progress?"]]];
            // Amount Migrated (MB)
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Amount Migr. (MB)"]]];
            // Elapsed Migration Time (seconds)
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Elapsed Migr. Time (sec.)"]]];
            // Migration Delay
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Migr. Delay"]]];
            // Migration Continue
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Migr. Continue"]]];
            
            if (accessStrategy == DeviceClassAccessStrategieSequential) {
                // Reclaim Storage Pool
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Recl. StgPool"]]];
            } else {
                // Reclaim Storage Pool
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Recl. StgPool"]]];
            }
            
        } else {
            //Pct Migr
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Pct Migr"]]];
            // High Mig Pct
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"High Mig Pct"]]];
            // Low Mig Pct
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Low Mig Pct"]]];
            // Migration Processes
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Migr Processes"]]];
            // Next Storage Pool
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Next StgPool"]]];
            // Maximum Size Threshold
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Max. Size Threshold"]]];
            // Migration in Progress?
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Migr. in Progress?"]]];
            // Amount Migrated (MB)
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Amount Migr. (MB)"]]];
            // Elapsed Migration Time (seconds)
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Elapsed Migr. Time (sec.)"]]];
            // Migration Delay
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Migr. Delay"]]];
            // Migration Continue
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Migr. Continue"]]];
            
        }
        
        if (accessStrategy == DeviceClassAccessStrategieSequential) {
            // Overflow Location
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Overflow Location"]]];
            // Collocate
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Collocate?"]]];
            // Reclamation Threshold
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Recl. Threshold"]]];
            // Maximum Scratch Volumes Allowed
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Max. Scratch Volumes"]]];
            // Number of Scratch Volumes Used
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Num. Scratch Volumes Used"]]];
            // Delay Period for Volume Reuse
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Delay for Vol. Reuse"]]];
            // Reclamation in Progress?
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Recl. in Progress?"]]];
        } else {
            // Overflow Location
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Overflow Location"]]];
            // Collocate
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Collocate?"]]];
            // Reclamation Threshold
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Recl. Threshold"]]];
            // Maximum Scratch Volumes Allowed
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Max. Scratch Volumes"]]];
            // Number of Scratch Volumes Used
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Num. Scratch Volumes Used"]]];
            // Delay Period for Volume Reuse
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Delay for Vol. Reuse"]]];
            // Reclamation in Progress?
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Recl. in Progress?"]]];

        }
        
        if (accessStrategy == DeviceClassAccessStrategieRandom) {
            // Cache Migrated Files?
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Cache Migr. Files?"]]];
        } else {
            // Cache Migrated Files?
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Cache Migr. Files?"]]];
        }
        
        // de-select Info
        [steps addObjectsFromArray:[KIFTestStep stepsToClosePopOver]];
        // de-select item
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
        
        [scenario addStepsFromArray:steps];
        
        
        return KIFTestStepResultSuccess;
    }];
    
    [scenario addStep:wrapper];
    
    
    return scenario;
}


@end
