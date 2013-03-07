//
//  KIFTestScenario+StoragePoolVolume.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 04.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "KIFTestScenario+StoragePoolVolume.h"
#import "KIFTestStep+StoragePoolVolume.h"
#import "KIFTestScenario+Common.h"
#import "KIFTestStep+Common.h"
#import "TestHelper.h"

@implementation KIFTestScenario (StoragePoolVolume)

+ (id)storagePoolVolumeScenarioToTestPropertiesForAction:(NSString *)actionName withOperationItem:(NSString *)itemId {
    return [self storagePoolVolumeScenarioToTestPropertiesForAction:actionName withOperationItem:itemId nonSelect:NO];
}

+ (id)storagePoolVolumeScenarioToTestPropertiesForAction:(NSString *)actionName withOperationItem:(NSString *)itemId nonSelect:(BOOL)nonSelect {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test Properties for Action %@ and Item %@ nonSelect=%d", actionName, itemId, nonSelect]];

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
        if (!nonSelect) {
            [steps addObject:[KIFTestStep stepToWaitForTappableViewWithAccessibilityLabel:itemId]];
            [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
        }
        
        // open action sheet
        [steps addObjectsFromArray:[KIFTestStep stepsToOpenActionSheet]];
        
        // open properties window
        [steps addObjectsFromArray:[KIFTestStep stepsToOpenActionPropertiesForAction:actionName]];
        
        // run the differend tests
        if ([Common string:actionName isEqualToString:@"define volume"]) {
            [steps addObjectsFromArray:[KIFTestStep storagePoolVolumeStepsToEnsureDefineParameterAndValuesForAccessStrategie:accessStrategy pooltype:pooltype andDeviceClassName:deviceClass]];
        }
        
        if ([Common string:actionName isEqualToString:@"update volume"]) {
            [steps addObjectsFromArray:[KIFTestStep storagePoolVolumeStepsToEnsureUpdateParameterAndValuesForAccessStrategie:accessStrategy
                                                                                                                 andPooltype:pooltype]];
        }
        
        // audit volume
        // nothing to test

        // delete volume
        // nothing to test

        // restore volume
        if ([Common string:actionName isEqualToString:@"restore volume"]) {
            [steps addObjectsFromArray:[KIFTestStep storagePoolVolumeStepsToEnsureRestoreParameterAndValues]];
        }

        // move data
        // nothing to test
        
        // vary online / offline
        // nothing to test
        
        // since we don't have all parameters jet to execute and we don't want to save the values > cancel the dialog when finished
        [steps addObject:[KIFTestStep stepToCancelParameterEditing]];
        
        // de-select item
        if (!nonSelect) {
            [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
        }
        
        [scenario addStepsFromArray:steps];
        
        return KIFTestStepResultSuccess;
    }];
    
    [scenario addStep:wrapper];
    
    return scenario;
}

+ (id)storagePoolVolumeScenarioToTestDetailLabelsForItem:(NSString *)itemId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test detail labels for itemId %@", itemId]];
    
    KIFTestStep *wrapper = [KIFTestStep stepWithDescription:@"wrapper" executionBlock:^(KIFTestStep *step, NSError **error) {
        
        NSMutableArray *steps = [[NSMutableArray alloc] init];
        
        NSDictionary *values = [TestHelper accessabilityElementValuesForLabel:itemId];
        
        DeviceClassAccessStrategie accessStrategy = [[values objectForKey:@"deviceClassAccessStrategie"] integerValue];
        
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item AccessStrategy %@ %u",
                                                               ((accessStrategy == DeviceClassAccessStrategieSequential) ? @"S" : @"R"), accessStrategy]]];

        NSString *deviceClassName = [values objectForKey:@"deviceClassName"];
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item deviceClassName '%@'", deviceClassName]]];
        
        
        NSString *reclamationType = [values objectForKey:@"reclamationType"];
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item reclamationType '%@'", reclamationType]]];
        
        // select item
        [steps addObject:[KIFTestStep stepToWaitForTappableViewWithAccessibilityLabel:itemId]];
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
        
        // select detail
        NSString *infoLabel = [NSString stringWithFormat:@"Info for %@", itemId];
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:infoLabel]];
        
        
        if ([Common string:deviceClassName isEqualToString:@"3592"]) {
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Scaled Capacity Applied"]]];
        } else {
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Scaled Capacity Applied"]]];
        }
        
        if (accessStrategy == DeviceClassAccessStrategieSequential) {
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Pct. Reclaimable Space"]]];
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Scratch Volume?"]]];
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Write Pass Number"]]];
            if ([Common string:reclamationType isEqualToString:@"SNAPlock"]) {
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Begin Reclaim Period"]]];
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"End Reclaim Period"]]];
            } else {
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Begin Reclaim Period"]]];
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"End Reclaim Period"]]];
            }
        } else {
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Pct. Reclaimable Space"]]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Scratch Volume?"]]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Write Pass Number"]]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Begin Reclaim Period"]]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"End Reclaim Period"]]];
        }
        
        if ([Common string:deviceClassName isEqualToString:@"LTO"] ||
            [Common string:deviceClassName isEqualToString:@"3592"]) {
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Drive Encryption Key Manager"]]];
        } else {
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Drive Encryption Key Manager"]]];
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

+ (id)storagePoolVolumeScenarioToTestDependentActionsWithOperationItem:(NSString *)itemId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test dependent actions for storagePoolvolume item %@", itemId]];

    KIFTestStep *wrapper = [KIFTestStep stepWithDescription:@"wrapper" executionBlock:^(KIFTestStep *step, NSError **error)
    {
        NSMutableArray *steps = [[NSMutableArray alloc] init];
        
        // possible Actions
        // define volume
        // update volume
        // audit volume
        // delete volume
        // restore volume
        // move data
        // set 1 volume(s) online
        // set 1 volume(s) offline
        
        // define volume only w/o selection!
        if (itemId) {
            ///
            NSDictionary *values = [TestHelper accessabilityElementValuesForLabel:itemId];
            
            NSString *pooltype = [values objectForKey:@"storagePoolType"];
            [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item pooltype '%@'", pooltype]]];
            
            DeviceClassAccessStrategie accessStrategy = [[values objectForKey:@"deviceClassAccessStrategie"] integerValue];
            
            [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item AccessStrategy %@ %u",
                                                                   ((accessStrategy == DeviceClassAccessStrategieSequential) ? @"S" : @"R"), accessStrategy]]];
            
            NSString *dataFormat = [values objectForKey:@"storagePoolDataFormat"];
            [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item poolformat '%@'", dataFormat]]];
            
            NSString *deviceClass = [values objectForKey:@"deviceClassName"];
            [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item deviceClass '%@'", deviceClass]]];
            
            NSString *reclamationType = [values objectForKey:@"reclamationType"];
            [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item reclamationType '%@'", reclamationType]]];
            
            // select item
            [steps addObject:[KIFTestStep stepToWaitForTappableViewWithAccessibilityLabel:itemId]];
            [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
            
            // open action sheet
            [steps addObjectsFromArray:[KIFTestStep stepsToOpenActionSheet]];
            ///
            
            
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"define volume"]];
            
            // update volume
            // nothing to test, always there
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"update volume"]];
                
            // audit volume
            if ([Common string:dataFormat isEqualToString:@"NATIVE"]
                || [Common string:dataFormat isEqualToString:@"NONBLOCK"]) {
                
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"audit volume"]];
            } else {
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"audit volume"]];
            }
            
            // delete volume
            // nothing to test, always there
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"delete volume"]];
            
            // restore volume
            if ([Common string:deviceClass isEqualToString:@"CENTERA"]) {
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"restore volume"]];
            } else {
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"restore volume"]];
            }
            
            // move data
            if ([Common string:pooltype isEqualToString:@"PRIMARY"]
                && ![Common string:deviceClass isEqualToString:@"CENTERA"]) {
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"move data"]];
            } else {
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"move data"]];
            }
            
            // set 1 volume(s) online
            // set 1 volume(s) offline
            if ([Common string:pooltype isEqualToString:@"PRIMARY"]
                && accessStrategy == DeviceClassAccessStrategieRandom) {
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"set 1 volume(s) online"]];
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"set 1 volume(s) offline"]];
            } else {
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"set 1 volume(s) online"]];
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"set 1 volume(s) offline"]];
            }
        } else {
            // define volume only w/o selection! and not for snaplock centra storagepools
//
//          cant't test this right now, becaus = no selection, no values!!!
//
//            if ([Common string:reclamationType isEqualToString:@"SNAPlock"] && [Common string:deviceClass isEqualToString:@"CENTERA"]) {
//                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"define volume"]];
//            } else {
//                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"define volume"]];
//            }
            
            // open action sheet
            [steps addObjectsFromArray:[KIFTestStep stepsToOpenActionSheet]];
            
            // no other action should be there!
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"update volume"]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"audit volume"]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"delete volume"]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"restore volume"]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"move data"]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"set 1 volume(s) online"]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"set 1 volume(s) offline"]];
        }
        
        // close actionsheet
        [steps addObjectsFromArray:[KIFTestStep stepsToCloseActionSheet]];
        // de-select item
        if (itemId) {
            [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
        }
        
        [scenario addStepsFromArray:steps];
        
        return KIFTestStepResultSuccess;
    }];
    
    [scenario addStep:wrapper];

    return scenario;
}

+ (id)storagePoolVolumeScenarioToSelectStoragePool:(NSString *)itemId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Select storagePool %@", itemId]];
    [scenario addStep:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:itemId]];
    [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
    return scenario;
}

+ (id)storagePoolVolumeScenarioToGoBackToStoragePools {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:@"Back to List of StoragePools"];
    NSString *backButtonLabel = @"StoragePools";
    [scenario addStep:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:backButtonLabel]];
    [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:backButtonLabel]];
    return scenario;
}


@end
