//
//  KIFTestStep+StoragePool.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "KIFTestStep+StoragePool.h"
#import "KIFTestStep+Common.h"

@implementation KIFTestStep (StoragePool)

+ (NSArray *)storagePoolStepsToEnsureBackupParameterAndValuesForAccessStrategie:(DeviceClassAccessStrategie)accessStrategie {
    NSMutableArray *steps = [NSMutableArray array];

    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Preview"]];
    
    if (accessStrategie == DeviceClassAccessStrategieSequential) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"VOLumesonly"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"VOLumesonly"]];        
    }
    
    [steps addObjectsFromArray:[KIFTestStep stepsToCancelActionParameterValue]];
    
    return steps;
}

+ (NSArray *)storagePoolStepsToEnsureCopyParameterAndValuesForAccessStrategie:(DeviceClassAccessStrategie)accessStrategie {
    NSMutableArray *steps = [NSMutableArray array];
    
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Preview"]];
    
    if (accessStrategie == DeviceClassAccessStrategieSequential) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"VOLumesonly"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"VOLumesonly"]];
    }
    
    [steps addObjectsFromArray:[KIFTestStep stepsToCancelActionParameterValue]];
    
    return steps;
}

+ (NSArray *)storagePoolStepsToEnsureRestoreParameterAndValues {
    NSMutableArray *steps = [NSMutableArray array];
    
    // nothing is == no. At first, there is no value
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"copy_pool_name"]];
    
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"ACTIVEDATAOnly" withValue:@"Yes"]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"active-data_pool_name"]];
    [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"copy_pool_name"]];
    
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"ACTIVEDATAOnly" withValue:@"No"]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"copy_pool_name"]];
    [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"active-data_pool_name"]];
    
    // reset
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"ACTIVEDATAOnly" withValue:@"No"]];
    
    return steps;
}

@end
