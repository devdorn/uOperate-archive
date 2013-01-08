//
//  KIFTestStep+Library.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "KIFTestStep+Library.h"
#import "KIFTestStep+Common.h"
#import "TestHelper.h"

@implementation KIFTestStep (Library)

+ (NSArray *)librayStepsToEnsureCheckinVolumename {
    NSMutableArray *steps = [NSMutableArray array];

    NSString *volumeNameLabel = @"volume_name";
    NSString *parameterName = @"SEARCH";

    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:parameterName withValue:@"Yes"]];
    [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:volumeNameLabel]];
    
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:parameterName withValue:@"No"]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:volumeNameLabel]];
    
    // reset to "not set"x
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:parameterName withValue:@"No"]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:volumeNameLabel]];
    
    return steps;
}

+ (NSArray *)librayStepsToEnsureCheckinOwner {
    NSMutableArray *steps = [NSMutableArray array];
    
    NSString *volumeNameLabel = @"OWNer";
    
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"SEARCH" withValue:@"Yes"]];
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"STATus" withValue:@"SCRatch"]];
    [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:volumeNameLabel]];

    // reset
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"SEARCH" withValue:@"Yes"]];
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"STATus" withValue:@"PRIvate*"]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:volumeNameLabel]];
    
    return steps;
}

+ (NSArray *)librayStepsToEnsureCheckinCheckLabelForLibraryType:(NSString *)libraryType {
    NSMutableArray *steps = [NSMutableArray array];
    
    NSString *volumeNameLabel = @"CHECKLabel";

    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"SEARCH" withValue:@"Yes"]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:volumeNameLabel]];

    if ([libraryType isEqualToString:@"SCSI"]) {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"No"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"No"]];
    }

    // and reset
    [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"SEARCH" withValue:@"Yes"]];


    if ([libraryType isEqualToString:@"SCSI"]) {
        [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"STATus" withValue:@"CLEaner"]];
    }
    
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:volumeNameLabel]];
    
    if ([libraryType isEqualToString:@"SCSI"]) {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"Yes"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Yes"]];
    }
    
    // and reset
    [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"STATus" withValue:@"PRIvate*"]];

    return steps;
}


+ (NSArray *)librayStepsToEnsureParameterAndValuesForLibraryType:(NSString *)libraryType {
    NSMutableArray *steps = [NSMutableArray array];
    // TODO: missing all "value dependent checks

    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"SEARCH"]];
    if ([libraryType isEqualToString:@"SCSI"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Bulk"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"Bulk"]];
    }
    [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];

    
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"STATus"]];
    if ([libraryType isEqualToString:@"SCSI"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"CLEaner"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"CLEaner"]];
    }
    [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];

    
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"CHECKLabel"]];
    if ([libraryType isEqualToString:@"SCSI"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Barcode"]];

        // TODO: No + SEARCH = Yes/Bulk nicht möglich
        // TODO: Yes + STATus = CLEaner nicht möglich
    } 
    [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];
    
    // Parameter check
    if ([libraryType isEqualToString:@"349X"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"DEVType"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"DEVType"]];
    }

    if ([libraryType isEqualToString:@"SCSI"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"CLEanings"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"CLEanings"]];
    }
    
    return steps;
}

@end
