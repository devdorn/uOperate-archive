//
//  KIFTestStep+StoragePoolVolume.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 04.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "KIFTestStep+StoragePoolVolume.h"
#import "KIFTestStep+Common.h"

@implementation KIFTestStep (StoragePoolVolume)

+ (NSArray *)storagePoolVolumeStepsToEnsureDefineParameterAndValuesForAccessStrategie:(DeviceClassAccessStrategie)accessStrategie pooltype:(NSString *)pooltype andDeviceClassName:(NSString *)deviceClassName {

    NSMutableArray *steps = [NSMutableArray array];
    
//    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Preview"]];
//    
//    if (accessStrategie == DeviceClassAccessStrategieSequential) {
//        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"VOLumesonly"]];
//    } else {
//        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"VOLumesonly"]];
//    }
//    
//    [steps addObjectsFromArray:[KIFTestStep stepsToCancelActionParameterValue]];
    
    return steps;
}

+ (NSArray *)storagePoolVolumeStepsToEnsureUpdateParameterAndValuesForAccessStrategie:(DeviceClassAccessStrategie)accessStrategie andPooltype:(NSString *)pooltype {
    
    NSMutableArray *steps = [NSMutableArray array];
    
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"ACCess"]];

    if ([Common string:pooltype isEqualToString:@"PRIMARY"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"UNAVailable"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"UNAVailable"]];
    }

    if ([Common string:pooltype isEqualToString:@"COPY"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"DEStroyed"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"DEStroyed"]];
    }

    [steps addObjectsFromArray:[KIFTestStep stepsToCancelActionParameterValue]];
    
    if (accessStrategie == DeviceClassAccessStrategieSequential) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Location"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"Location"]];
    }
    
    return steps;
}

+ (NSArray *)storagePoolVolumeStepsToEnsureRestoreParameterAndValues {
    
    NSMutableArray *steps = [NSMutableArray array];
    
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"ACTIVEDATAOnly" withValue:@"Yes"]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"ACTIVEDATAPool"]];
    
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"ACTIVEDATAOnly" withValue:@"No"]];
    [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"ACTIVEDATAPool"]];
    
    // reset
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"ACTIVEDATAOnly" withValue:@"No"]];
    
    return steps;
}

@end
