//
//  NSObject+KIFTestScenario_Addition.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "KIFTestScenario+Additions.h"
#import "KIFTestStep.h"
#import "KIFTestStep+Additions.h"

@implementation KIFTestScenario (Additions)

+ (id)scenarioToSwitchToDemoData{
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:@"Switch to Demo data."];
    [scenario addStep:[KIFTestStep stepToReset]];

//    [scenario addStep:[KIFTestStep stepToEnterText:@"user@example.com" intoViewWithAccessibilityLabel:@"Login User Name"]];
//    [scenario addStep:[KIFTestStep stepToEnterText:@"thisismypassword" intoViewWithAccessibilityLabel:@"Login Password"]];
//    [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Log In"]];
//    
//    // Verify that the login succeeded
//    [scenario addStep:[KIFTestStep stepToWaitForTappableViewWithAccessibilityLabel:@"Welcome"]];
    
    return scenario;
}

@end
