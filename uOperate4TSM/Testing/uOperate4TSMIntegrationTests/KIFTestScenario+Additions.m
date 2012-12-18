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
    
    [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Done settings" traits:UIAccessibilityTraitButton]];
    
    return scenario;
}

@end
