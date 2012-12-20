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

@implementation KIFTestScenario (Library)

+ (id)libraryScenarioToTestPropertiesForAction:(NSString *)actionName withOperationItem:(NSString *)itemId andServer:(NSString *)serverId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test Properties for Action %@ and Item %@",actionName, itemId]];

    // select item
    [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
    
    // open action sheet
    [scenario addStepsFromArray:[KIFTestStep stepsToOpenActionSheet]];
    
    // opern properties window
    [scenario addStepsFromArray:[KIFTestStep stepsToOpenActionPropertiesForAction:actionName]];
    
    // run differend tests
    // and yes, switch in Obj-C sucks!
    if ([actionName isEqualToString:@"audit library"]) {
        [scenario addStepsFromArray:[KIFTestStep librayStepsForActionAuditlibrary]];
    }
    return scenario;
}

@end
