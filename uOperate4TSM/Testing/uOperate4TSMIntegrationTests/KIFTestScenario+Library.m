//
//  KIFTestScenario+Library.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "KIFTestScenario+Library.h"
#import "KIFTestStep+Library.h"
#import "KIFTestStep+Common.h"
#import "OperationItemActionsReader.h"
#import "TestHelper.h"

@implementation KIFTestScenario (Library)

+ (id)libraryScenarioToTestLibraryTypeDependentActionsWithOperationItem:(NSString *)itemId{
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test type dependent actions for library item %@", itemId]];

    KIFTestStep *testResult = [KIFTestStep stepWithDescription:@"wrapper" executionBlock:^(KIFTestStep *step, NSError **error) {
        NSDictionary *values = [TestHelper accessabilityElementValuesForLabel:itemId];
        if (values.count > 0) {
            
            NSString *type = [values objectForKey:@"libraryType"];
          
            [scenario addStep:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item type '%@'", type]]];
            
            // select item
            [scenario addStep:[KIFTestStep stepToWaitForTappableViewWithAccessibilityLabel:itemId]];
            [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
            
            // open action sheet
            [scenario addStepsFromArray:[KIFTestStep stepsToOpenActionSheet]];
            
            // possible actions
            /*
             audit library
             checkin libvolume
             checkout libvolume
             label libvolume
             library volumes
             */
            
            NSMutableArray *actionSteps = [NSMutableArray array];
            NSString *auditActionName = @"audit library";
            NSString *checkinActionName = @"checkin libvolume";
            NSString *checkoutActionName = @"checkout libvolume";
            NSString *labelActionName = @"label libvolume";
            NSString *libVolActionName = @"list library volumes";
            
            
            if ([Common string:type isEqualToString:@"MANUAL"]) {
                [actionSteps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:auditActionName traits:UIAccessibilityTraitStaticText]];
                [actionSteps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:checkinActionName traits:UIAccessibilityTraitStaticText]];
                [actionSteps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:checkoutActionName traits:UIAccessibilityTraitStaticText]];
                [actionSteps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:labelActionName traits:UIAccessibilityTraitStaticText]];
            } else {
                [actionSteps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:auditActionName traits:UIAccessibilityTraitStaticText]];
                [actionSteps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:checkinActionName traits:UIAccessibilityTraitStaticText]];
                [actionSteps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:checkoutActionName traits:UIAccessibilityTraitStaticText]];
                [actionSteps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:labelActionName traits:UIAccessibilityTraitStaticText]];
            }
            
            [actionSteps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:libVolActionName traits:UIAccessibilityTraitStaticText]];
            
            [scenario addStepsFromArray:actionSteps];
            
            // close action sheet
            [scenario addStepsFromArray:[KIFTestStep stepsToCloseActionSheet]];
            
            // de-select item
            [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
            
            return KIFTestStepResultSuccess;
        } else {
            *error = [NSError
                      errorWithDomain:ERROR_DOMAIN
                      code:-1
                      userInfo:[NSDictionary
                                dictionaryWithObject:@"Could not find OperationItem."
                                forKey:NSLocalizedDescriptionKey]];

            return KIFTestStepResultFailure;
        }
    }];
    
    [scenario addStep:testResult];
    
    return scenario;
}

+ (id)libraryScenarioToTestPropertiesForAction:(NSString *)actionName withOperationItem:(NSString *)itemId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test Properties for Action %@ and Item %@",actionName, itemId]];
    
    KIFTestStep *wrapper = [KIFTestStep stepWithDescription:@"wrapper for library type dependent steps" executionBlock:^(KIFTestStep *step, NSError **error) {

        NSDictionary *values = [TestHelper accessabilityElementValuesForLabel:itemId];
        NSString *type = [values objectForKey:@"libraryType"];
        [scenario addStep:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item type '%@'", type]]];

        // select item
        [scenario addStep:[KIFTestStep stepToWaitForTappableViewWithAccessibilityLabel:itemId]];
        [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];

        // open action sheet
        [scenario addStepsFromArray:[KIFTestStep stepsToOpenActionSheet]];
        
        // open properties window
        [scenario addStepsFromArray:[KIFTestStep stepsToOpenActionPropertiesForAction:actionName]];
        
        // run differend tests
        // and yes, switch in Obj-C sucks!
        
        // checkin libvolume
        if ([Common string:actionName isEqualToString:@"checkin libvolume"]) {
            [scenario addStepsFromArray:[KIFTestStep librayStepsToEnsureCheckinParameterAndValuesForLibraryType:type]];
            [scenario addStepsFromArray:[KIFTestStep librayStepsToEnsureCheckinVolumename]];
            [scenario addStepsFromArray:[KIFTestStep librayStepsToEnsureCheckinOwner]];
            [scenario addStepsFromArray:[KIFTestStep librayStepsToEnsureCheckinCheckLabelForLibraryType:type]];
        }
        
        // checkout libvolume
        if ([Common string:actionName isEqualToString:@"checkout libvolume"]) {
            [scenario addStepsFromArray:[KIFTestStep librayStepsToEnsureCheckoutParameterAndValuesForLibraryType:type]];
        }
        
        // label libvolume
        if ([Common string:actionName isEqualToString:@"label libvolume"]) {
            [scenario addStepsFromArray:[KIFTestStep librayStepsToEnsureLabelParameterAndValuesForLibraryType:type]];
            [scenario addStepsFromArray:[KIFTestStep librayStepsToEnsureLabelVolumeNameForLibraryType:type]];
        }
        
        // since we don't have all parameters jet to execute and we don't want to save the values > cancel the dialog when finished
        [scenario addStep:[KIFTestStep stepToCancelParameterEditing]];
        //[scenario addStepsFromArray:[KIFTestStep stepsToExecuteActionWithParameter]];

        
        // de-select item
        [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
        
        return KIFTestStepResultSuccess;
    }];
    
    [scenario addStep:wrapper];
    
    return scenario;
}

@end
