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

@end
