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

#define kStgPoolPNameDESCription @"DESCription"
#define kStgPoolPNameACCess @"ACCess"
#define kStgPoolPNameMAXSIze @"MAXSIze"
#define kStgPoolPNameCRCData @"CRCData"
#define kStgPoolPNameNEXTstgpool @"NEXTstgpool"
#define kStgPoolPNameHIghmig @"HIghmig"
#define kStgPoolPNameLOwmig @"LOwmig"
#define kStgPoolPNameMIGPRocess @"MIGPRocess"
#define kStgPoolPNameMIGDelay @"MIGDelay"
#define kStgPoolPNameMIGContinue @"MIGContinue"
#define kStgPoolPNameCOPYSTGpools @"COPYSTGpools"
#define kStgPoolPNameAUTOCopy @"AUTOCopy"
#define kStgPoolPNameCOPYContinue @"COPYContinue"
#define kStgPoolPNameACTIVEDATApools @"ACTIVEDATApools"
#define kStgPoolPNameSHRED @"SHRED"
#define kStgPoolPNameNEXTstgpool @"NEXTstgpool"
#define kStgPoolPNameREClaim @"REClaim"
#define kStgPoolPNameRECLAIMProcess @"RECLAIMProcess"
#define kStgPoolPNameRECLAIMSTGpool @"RECLAIMSTGpool"
#define kStgPoolPNameCOLlocate @"COLlocate"
#define kStgPoolPNameMAXSCRatch @"MAXSCRatch"
#define kStgPoolPNameREUSEdelay @"REUSEdelay"
#define kStgPoolPNameOVFLOcation @"OVFLOcation"
#define kStgPoolPNameDEDUPlicate @"DEDUPlicate"
#define kStgPoolPNameIDENTIFYPRocess @"IDENTIFYPRocess"
#define kStgPoolPNameOFFSITERECLAIMLimit @"OFFSITERECLAIMLimit"

+ (NSArray *)storagePoolStepsToEnsureUpdateParameterAndValuesForPooltype:(NSString *)pooltype
                                                         accessStrategie:(DeviceClassAccessStrategie)accessStrategie
                                                         deviceClassName:(NSString *)deviceClassName
                                                           andPoolFormat:(NSString *)poolFormat {
    NSMutableArray *steps = [NSMutableArray array];
   
    if ([Common string:pooltype isEqualToString:@"primary"]
        && accessStrategie == DeviceClassAccessStrategieRandom) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameDESCription]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameACCess]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameMAXSIze]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameCRCData]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameNEXTstgpool]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameHIghmig]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameLOwmig]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameMIGPRocess]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameMIGDelay]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameMIGContinue]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameCOPYSTGpools]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameAUTOCopy]];
        
        // only if CopySTGPools. first there are none
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameCOPYContinue]];
        [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:kStgPoolPNameCOPYSTGpools withValue:@"Test_C_S_NATive"]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameCOPYContinue]];
        // reset Value
        [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:kStgPoolPNameCOPYSTGpools withValue:@"Test_C_S_NATive"]];
        
        if ([Common string:poolFormat isEqualToString:@"native"]
            || [Common string:poolFormat isEqualToString:@"nonblock"]) {
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameACTIVEDATApools]];
        } else {
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameACTIVEDATApools]];
        }
        
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameSHRED]];
    }
    
    BOOL isCentera = [Common string:deviceClassName isEqualToString:@"CENTERA"];
    
    if ([Common string:pooltype isEqualToString:@"primary"]
        && accessStrategie == DeviceClassAccessStrategieSequential) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameDESCription]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameACCess]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameCOLlocate]];
        if (isCentera) {
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameMAXSCRatch]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameREUSEdelay]];
        } else {
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameMAXSCRatch]];
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameREUSEdelay]];
        }
        
        if ([Common string:poolFormat isEqualToString:@"NETAPPDUMP"]
            || [Common string:poolFormat isEqualToString:@"CELERADUMP"]
            || [Common string:poolFormat isEqualToString:@"NDMPDUMP"]) {
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameMAXSIze]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameCRCData]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameNEXTstgpool]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameHIghmig]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameLOwmig]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameREClaim]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameRECLAIMProcess]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameRECLAIMSTGpool]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameOVFLOcation]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameMIGPRocess]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameMIGDelay]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameMIGContinue]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameCOPYSTGpools]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameAUTOCopy]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameCOPYContinue]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameACTIVEDATApools]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameDEDUPlicate]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameIDENTIFYPRocess]];
        } else {
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameMAXSIze]];
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameCRCData]];
            
            if (isCentera) {
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameNEXTstgpool]];
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameHIghmig]];
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameLOwmig]];
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameREClaim]];
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameRECLAIMProcess]];
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameRECLAIMSTGpool]];
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameOVFLOcation]];
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameMIGPRocess]];
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameMIGDelay]];
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameMIGContinue]];
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameCOPYSTGpools]];
            } else {
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameNEXTstgpool]];
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameHIghmig]];
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameLOwmig]];
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameREClaim]];
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameRECLAIMProcess]];
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameRECLAIMSTGpool]];
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameOVFLOcation]];
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameMIGPRocess]];
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameMIGDelay]];
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameMIGContinue]];
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameCOPYSTGpools]];
            }

            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameAUTOCopy]];
            
            // only if CopySTGPools. first there are none
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameCOPYContinue]];
            [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:kStgPoolPNameCOPYSTGpools withValue:@"Test_C_S_NATive"]];
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameCOPYContinue]];
            // reset Value
            [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:kStgPoolPNameCOPYSTGpools withValue:@"Test_C_S_NATive"]];
            
            if ([Common string:poolFormat isEqualToString:@"native"]
                || [Common string:poolFormat isEqualToString:@"nonblock"]) {
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameACTIVEDATApools]];
            } else {
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameACTIVEDATApools]];
            }
            
            if ([Common string:deviceClassName isEqualToString:@"FILE"]) {
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameDEDUPlicate]];
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameIDENTIFYPRocess]];
                [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:kStgPoolPNameDEDUPlicate withValue:@"Yes"]];
                [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameIDENTIFYPRocess]];
                // reset
                [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:kStgPoolPNameDEDUPlicate withValue:@"Yes"]];
            } else {
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameDEDUPlicate]];
                [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameIDENTIFYPRocess]];
            }

        }
    }
    
    if ([Common string:pooltype isEqualToString:@"copy"]
        || [Common string:pooltype isEqualToString:@"activedata"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameDESCription]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameACCess]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameCRCData]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameREClaim]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameRECLAIMProcess]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameOFFSITERECLAIMLimit]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameCOLlocate]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameMAXSCRatch]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameREUSEdelay]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameOVFLOcation]];

        if ([Common string:deviceClassName isEqualToString:@"FILE"]) {
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameDEDUPlicate]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameIDENTIFYPRocess]];
            [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:kStgPoolPNameDEDUPlicate withValue:@"Yes"]];
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:kStgPoolPNameIDENTIFYPRocess]];
            // reset
            [steps addObjectsFromArray:[KIFTestStep stepsToChangeListValueForParameter:kStgPoolPNameDEDUPlicate withValue:@"Yes"]];
        } else {
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameDEDUPlicate]];
            [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:kStgPoolPNameIDENTIFYPRocess]];
        }
    }
    
    return steps;
}


@end
