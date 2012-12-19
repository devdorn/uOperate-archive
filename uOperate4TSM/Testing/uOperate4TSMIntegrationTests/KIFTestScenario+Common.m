//
//  NSObject+KIFTestScenario_Addition.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "KIFTestScenario+Common.h"
#import "KIFTestStep.h"
#import "KIFTestStep+Common.h"

@implementation KIFTestScenario (Common)

+ (id)scenarioToReset {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:@"Reset"];
    [scenario addStepsFromArray:[KIFTestStep stepsToReset]];
    return scenario;
}

+ (id)scenarioToTestSettingsPopUp{
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:@"Test Settings"];
    
    [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Settings" traits:UIAccessibilityTraitButton]];
    [scenario addStep:[KIFTestStep stepToSetOn:YES forSwitchWithAccessibilityLabel:@"Use Demo Data"]];
    [scenario addStep:[KIFTestStep stepToSetOn:NO forSwitchWithAccessibilityLabel:@"Use Demo Data"]];
    [scenario addStep:[KIFTestStep stepToSetOn:YES forSwitchWithAccessibilityLabel:@"Use Demo Data"]];
    [scenario addStep:[KIFTestStep stepToEnterText:@"http://www.urwtec.de" intoViewWithAccessibilityLabel:@"BaseUrl"]];
    
//    [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"done"]];
//    [scenario addStep:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"done"]];
// Fake "done" Button horizontal iPad
    [scenario addStep:[KIFTestStep stepToTapScreenAtPoint:CGPointMake(178, 866)]];
    
    [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Done settings" traits:UIAccessibilityTraitButton]];
    [scenario addStep:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"TSM Instances"]];
    
    return scenario;
}

@end
