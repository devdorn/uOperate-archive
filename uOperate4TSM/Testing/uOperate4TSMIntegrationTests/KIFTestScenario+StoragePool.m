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

+ (id)storagePoolScenarioToTestDetailLabelsForItem:(NSString *)itemId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test Detail Labels for itemId %@", itemId]];
    
    KIFTestStep *wrapper = [KIFTestStep stepWithDescription:@"wrapper for storage pool dependent steps" executionBlock:^(KIFTestStep *step, NSError **error) {
        
        NSMutableArray *steps = [[NSMutableArray alloc] init];

        NSDictionary *values = [TestHelper accessabilityElementValuesForLabel:itemId];
        
        NSString *pooltype = [values objectForKey:@"storagePoolType"];
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item pooltype '%@'", pooltype]]];
        
        DeviceClassAccessStrategie accessStrategy = [[values objectForKey:@"deviceClassAccessStrategie"] integerValue];
        
        [steps addObject:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item AccessStrategy %@ %u",
                                                               ((accessStrategy == DeviceClassAccessStrategieSequential) ? @"S" : @"R"), accessStrategy]]];
        
        // select item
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
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Migration Processes"]]];
            // Next Storage Pool
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Next Storage Pool"]]];
            // Maximum Size Threshold
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Max. Size Threshold"]]];
            // Migration in Progress?
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Migration in Progress?"]]];
            // Amount Migrated (MB)
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Amount Migrated (MB)"]]];
            // Elapsed Migration Time (seconds)
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Elapsed Migration Time (seconds)"]]];
            // Migration Delay
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Migration Delay"]]];
            // Migration Continue
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Migration Continue"]]];
            
            if (accessStrategy == DeviceClassAccessStrategieSequential) {
                // Reclaim Storage Pool
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Reclaim Storage Pool"]]];
            } else {
                // Reclaim Storage Pool
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Reclaim Storage Pool"]]];
            }
            
        } else {
            //Pct Migr
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Pct Migr"]]];
            // High Mig Pct
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"High Mig Pct"]]];
            // Low Mig Pct
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Low Mig Pct"]]];
            // Migration Processes
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Migration Processes"]]];
            // Next Storage Pool
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Next Storage Pool"]]];
            // Maximum Size Threshold
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Max. Size Threshold"]]];
            // Migration in Progress?
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Migration in Progress?"]]];
            // Amount Migrated (MB)
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Amount Migrated (MB)"]]];
            // Elapsed Migration Time (seconds)
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Elapsed Migration Time (seconds)"]]];
            // Migration Delay
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Migration Delay"]]];
            // Migration Continue
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Migration Continue"]]];
        }
        
        if (accessStrategy == DeviceClassAccessStrategieSequential) {
            // Overflow Location
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Overflow Location"]]];
            // Collocate
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Collocate?"]]];
            // Reclamation Threshold
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Reclamation Threshold"]]];
            // Maximum Scratch Volumes Allowed
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Max. Scratch Volumes"]]];
            // Number of Scratch Volumes Used
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Num. Scratch Volumes Used"]]];
            // Delay Period for Volume Reuse
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Delay Period for Volume Reuse"]]];
            // Reclamation in Progress?
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Reclamation in Progress?"]]];
        } else {
            // Overflow Location
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Overflow Location"]]];
            // Collocate
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Collocate?"]]];
            // Reclamation Threshold
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Reclamation Threshold"]]];
            // Maximum Scratch Volumes Allowed
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Max. Scratch Volumes"]]];
            // Number of Scratch Volumes Used
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Num. Scratch Volumes Used"]]];
            // Delay Period for Volume Reuse
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Delay Period for Volume Reuse"]]];
            // Reclamation in Progress?
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Reclamation in Progress?"]]];

        }
        
        if (accessStrategy == DeviceClassAccessStrategieRandom) {
            // Cache Migrated Files?
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:[TestHelper labelForText:@"Cache Migrated Files?"]]];
        } else {
            // Cache Migrated Files?
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:[TestHelper labelForText:@"Cache Migrated Files?"]]];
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
