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
#import "TestHelper.h"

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
    [scenario addStepsFromArray:[KIFTestStep stepsToCloseActionSheet]];

    
    return scenario;
}

+ (id)scenarioToShowOperationItemListForMenueName:(NSString *)menueName withSubMenue:(NSString *)subMenueName withServer:(NSString *)serverId {
    
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Show List for Menue %@ and SubMenue %@", menueName, (subMenueName) ? subMenueName: @"no submenue"]];
    
    KIFTestStep *testResult = [KIFTestStep stepWithDescription:@"wrapper" executionBlock:^(KIFTestStep *step, NSError **error) {
        
        if (!Common.isIPad) {
            // test for existing of Main Menu
            if (![TestHelper hasAccessabilityElementWithLabel:@"TSM Instances"]) {
                // go back (right now, we assume that we are at a operations list)
                NSString *backButtonText = nil;
                if (subMenueName) {
                    if ([Common string:menueName isEqualToString:@"StoragePool Volumes"]) {
                        backButtonText = @"StoragePools";
                    }
                }
                [scenario addStepsFromArray:[KIFTestStep stepsForIPhoneToGetBackToServerMenueFromOperationalPanelWithServer:serverId withSubMenue:backButtonText]];
                
            }
        }
        
        [scenario addStepsFromArray:[KIFTestStep stepsToEnsureListForOperationItemWithMenue:menueName withSubMenueName:subMenueName withServer:serverId]];
        
        return KIFTestStepResultSuccess;
    }];
    
    [scenario addStep:testResult];
    
    return scenario;

}

+ (id)scenarioToShowOperationItemListForMenueName:(NSString *)menueName withServer:(NSString *)serverId {
    return [KIFTestScenario scenarioToShowOperationItemListForMenueName:menueName withSubMenue:nil withServer:serverId];
}

+ (id)scenarionToSortListWithName:(NSString *)name byColumn:(NSString *)column withDirection:(SortDirection)sortDirection {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test sorting for operation item list '%@' with column '%@' and SortDirection '%@'", name, column, [Common textForSortDirection:sortDirection]]];
    [scenario addStepsFromArray:[KIFTestStep stepsToSortOperationItemListByColumn:column withDirection:sortDirection]];
    return scenario;
}

@end
