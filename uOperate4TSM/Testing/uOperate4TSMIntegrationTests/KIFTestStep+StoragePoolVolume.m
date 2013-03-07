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
    
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"ACCess"]];
    
    if ([Common string:pooltype isEqualToString:@"COPY"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"UNAVailable"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"UNAVailable"]];
    }
    
    [steps addObjectsFromArray:[KIFTestStep stepsToCancelActionParameterValue]];
    
    if ([Common string:deviceClassName isEqualToString:@"DISK"]
        || [Common string:deviceClassName isEqualToString:@"FILE"]) {
        
        // we need to set the mandatory value "volume_name" to check, if Numberofvolumes/Formatsize stuff works
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"volume_name"]];
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"volume_name"]];
        [steps addObject:[KIFTestStep stepToEnterText:@"opt/tivoli/tsm/server/bin/sbkup01.dsm" intoViewWithAccessibilityLabel:@"volume_name_field"]];
        [steps addObjectsFromArray:[KIFTestStep stepsToTapDoneOnKeyboard]];
        [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];

        
        // Enter text > Numberofvolumes
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Numberofvolumes"]];
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Numberofvolumes"]];
        [steps addObject:[KIFTestStep stepToEnterText:@"123" intoViewWithAccessibilityLabel:@"Numberofvolumes_field"]];
        [steps addObjectsFromArray:[KIFTestStep stepsToTapDoneOnKeyboard]];
        [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];
        
        // delete text > Formatsize
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Formatsize"]];
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Formatsize"]];
        [steps addObject:[KIFTestStep stepToEnterText:@"" intoViewWithAccessibilityLabel:@"Formatsize_field"]];
        [steps addObjectsFromArray:[KIFTestStep stepsToTapDoneOnKeyboard]];
        [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];

        // check execute > must be disabled
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Execute action disabled" traits:UIAccessibilityTraitButton || UIAccessibilityTraitNotEnabled]];

        // add text > Formatsize
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Formatsize"]];
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Formatsize"]];
        [steps addObject:[KIFTestStep stepToEnterText:@"123" intoViewWithAccessibilityLabel:@"Formatsize_field"]];
        [steps addObjectsFromArray:[KIFTestStep stepsToTapDoneOnKeyboard]];
        [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];

         // check execute? Must be enabled now
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Execute action" traits:UIAccessibilityTraitButton]];
         
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"Numberofvolumes"]];
    }
    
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
