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
    
    NSString *useDemoDataLabel = @"Use Demo Data";
    [scenario addStep:[KIFTestStep stepToSetOn:YES forSwitchWithAccessibilityLabel:useDemoDataLabel]];
    [scenario addStep:[KIFTestStep stepToSetOn:NO forSwitchWithAccessibilityLabel:useDemoDataLabel]];
    [scenario addStep:[KIFTestStep stepToSetOn:YES forSwitchWithAccessibilityLabel:useDemoDataLabel]];
    [scenario addStep:[KIFTestStep stepToEnterText:@"http://www.urwtec.de" intoViewWithAccessibilityLabel:@"BaseUrl"]];

    [scenario addStepsFromArray:[KIFTestStep stepsToTapDoneOnKeyboard]];
    
    [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Done settings" traits:UIAccessibilityTraitButton]];
    [scenario addStep:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"TSM Instances"]];
    
    return scenario;
}

+ (id)scenarioToShowPropertiesForAction:(NSString *)actionName withServer:(NSString *)serverId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Show Properties for Action %@",actionName]];
    
    [scenario addStepsFromArray:[KIFTestStep stepsToOpenActionSheet]];
    [scenario addStepsFromArray:[KIFTestStep stepsToOpenActionPropertiesForAction:actionName]];
    
    return scenario;
}

+ (id)scenarioToShowOperationItemList:(NSString *)menuName withServer:(NSString *)serverId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Show List for Menue %@", menuName]];
    [scenario addStepsFromArray:[KIFTestStep stepsToEnsureListForOperationItemMenue:(NSString *)menuName withServer:(NSString *)serverId]];
    return scenario;
}


@end
