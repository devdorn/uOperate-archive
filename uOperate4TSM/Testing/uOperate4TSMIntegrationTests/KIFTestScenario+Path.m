//
//  KIFTestScenario+Path.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "KIFTestScenario+Path.h"
#import "KIFTestStep+Common.h"
#import "KIFTestStep+Path.h"
#import "TestHelper.h"

@implementation KIFTestScenario (Path)

+ (id)pathScenarioToTestPropertiesForAction:(NSString *)actionName withOperationItem:(NSString *)itemId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test Properties for Action %@ and Item %@",actionName, itemId]];

    KIFTestStep *testResult = [KIFTestStep stepWithDescription:@"wrapper" executionBlock:^(KIFTestStep *step, NSError **error) {
        NSDictionary *values = [TestHelper accessabilityElementValuesForLabel:itemId];
        if (values.count > 0) {
            
            NSString *type = [values objectForKey:@"destionationType"];

            [scenario addStep:[KIFTestStep descriptionStepWithText:[NSString stringWithFormat:@"Found item destionationType '%@'", type]]];
            
            // select item
            [scenario addStep:[KIFTestStep stepToWaitForTappableViewWithAccessibilityLabel:itemId]];
            [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
            
            // open action sheet
            [scenario addStepsFromArray:[KIFTestStep stepsToOpenActionSheet]];
            
            // open properties window
            [scenario addStepsFromArray:[KIFTestStep stepsToOpenActionPropertiesForAction:actionName]];

            // possible actions
            /*
            set path(s) online
            set path(s) offline
            update path 
             */

           
            // update path
            if ([Common string:actionName isEqualToString:@"update path"]) {
                [scenario addStepsFromArray:[KIFTestStep pathStepsToEnsureParameterForDestType:type]];
            }
                       
            // since we don't have all parameters jet to execute and we don't want to save the values > cancel the dialog when finished
            [scenario addStep:[KIFTestStep stepToCancelParameterEditing]];
            //[scenario addStepsFromArray:[KIFTestStep stepsToExecuteActionWithParameter]];
            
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
@end
