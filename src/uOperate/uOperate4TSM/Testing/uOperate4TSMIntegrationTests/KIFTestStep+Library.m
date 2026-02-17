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

#pragma mark - checkin libvolume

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

    if ([Common string:libraryType isEqualToString:@"SCSI"]) {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"No"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"No"]];
    }

    // and reset
    [steps addObjectsFromArray:[KIFTestStep stepsToCancelActionParameterValue]];
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"SEARCH" withValue:@"Yes"]];


    if ([Common string:libraryType isEqualToString:@"SCSI"]) {
        [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"STATus" withValue:@"CLEaner"]];
    }
    
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:volumeNameLabel]];
    if ([Common string:libraryType isEqualToString:@"SCSI"]) {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"Yes"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Yes"]];
    }
    
    // and reset
    [steps addObjectsFromArray:[KIFTestStep stepsToCancelActionParameterValue]];
    [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:@"STATus" withValue:@"PRIvate*"]];

    return steps;
}


+ (NSArray *)librayStepsToEnsureCheckinParameterAndValuesForLibraryType:(NSString *)libraryType {
    NSMutableArray *steps = [NSMutableArray array];

    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"SEARCH"]];
    if ([Common string:libraryType isEqualToString:@"SCSI"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Bulk"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"Bulk"]];
    }
    [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];

    
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"STATus"]];
    if ([Common string:libraryType isEqualToString:@"SCSI"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"CLEaner"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"CLEaner"]];
    }
    [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];

    
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"CHECKLabel"]];
    if ([Common string:libraryType isEqualToString:@"SCSI"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Barcode"]];
    }
    [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];
    
    // Parameter check
    if ([Common string:libraryType isEqualToString:@"349X"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"DEVType"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"DEVType"]];
    }

    if ([Common string:libraryType isEqualToString:@"SCSI"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"CLEanings"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"CLEanings"]];
    }
    
    return steps;
}

#pragma mark - checkout libvolume

+ (NSArray *)librayStepsToEnsureCheckoutParameterAndValuesForLibraryType:(NSString *)libraryType {
    NSMutableArray *steps = [NSMutableArray array];
    
    if ([Common string:libraryType isEqualToString:@"SCSI"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"CHECKLabel"]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"FORCE"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"CHECKLabel"]];
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"FORCE"]];
    }
    
    if ([Common string:libraryType isEqualToString:@"ACSLS"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"CAP"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"CAP"]];
    }
    
    return steps;
}


#pragma mark - label libvolume

+ (NSArray *)librayStepsToEnsureLabelParameterAndValuesForLibraryType:(NSString *)libraryType {
    NSMutableArray *steps = [NSMutableArray array];
    
    if (![Common string:libraryType isEqualToString:@"MANUAL"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"SEARCH"]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"CHECKIN"]];
    } else {
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"SEARCH"]];
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"CHECKIN"]];
    }
    
    if (![Common string:libraryType isEqualToString:@"MANUAL"]) {
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"SEARCH"]];
        if ([Common string:libraryType isEqualToString:@"SCSI"]) {
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Bulk"]];
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"LABELSource"]];
        } else  {
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"Bulk"]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"LABELSource"]];
        }
        [steps addObjectsFromArray:[KIFTestStep stepsToCancelActionParameterValue]];
    }
    
    return steps;
}

+ (NSArray *)librayStepsToEnsureLabelVolumeNameForLibraryType:(NSString *)libraryType {
    NSMutableArray *steps = [NSMutableArray array];
    
    NSString *volumeNameLabel = @"volume_name";
    NSString *parameterName = @"SEARCH";
    NSString *vollistLabel = @"volume list or volume range";
    if (![Common string:libraryType isEqualToString:@"MANUAL"]) {
        [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:parameterName withValue:@"Yes" andDone:NO]];
        [steps addObject:[KIFTestStep stepToEnterText:@"100-200" intoViewWithAccessibilityLabel:vollistLabel]];
        [steps addObjectsFromArray:[KIFTestStep stepsToTapDoneOnKeyboard]];
        [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];

        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:volumeNameLabel]];

        [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:parameterName withValue:@"Yes" andDone:NO]];

        [steps addObject:[KIFTestStep stepToEnterText:@"" intoViewWithAccessibilityLabel:vollistLabel]];
        [steps addObjectsFromArray:[KIFTestStep stepsToTapDoneOnKeyboard]];
        [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];
        
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:volumeNameLabel]];
    } else {
        // on MANUAL no SEARCH ergo SEARCH not set (?)
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:volumeNameLabel]];
    }
    
    return steps;
}

@end
