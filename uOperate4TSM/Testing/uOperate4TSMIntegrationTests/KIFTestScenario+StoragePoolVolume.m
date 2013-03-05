//
//  KIFTestScenario+StoragePoolVolume.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 04.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "KIFTestScenario+StoragePoolVolume.h"
#import "KIFTestStep+StoragePoolVolume.h"
#import "KIFTestScenario+Common.h"

@implementation KIFTestScenario (StoragePoolVolume)

+ (id)storagePoolVolumeScenarioToTestPropertiesForAction:(NSString *)actionName withOperationItem:(NSString *)itemId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test Properties for Action %@ and Item %@", actionName, itemId]];

    // dummy
    [scenario addStep:[KIFTestStep stepThatSucceeds]];
    
    return scenario;
}

+ (id)storagePoolVolumeScenarioToTestDetailLabelsForItem:(NSString *)itemId {
     KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test detail labels for itemId %@", itemId]];
    
    // dummy
    [scenario addStep:[KIFTestStep stepThatSucceeds]];
    
    return scenario;
}

+ (id)storagePoolVolumeScenarioToTestDependentActionsWithOperationItem:(NSString *)itemId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test dependent actions for storagePoolvolume item %@", itemId]];

    // dummy
    [scenario addStep:[KIFTestStep stepThatSucceeds]];

    return scenario;
}

+ (id)storagePoolVolumeScenarioToSelectStoragePool:(NSString *)itemId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Select storagePool %@", itemId]];
    [scenario addStep:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:itemId]];
    [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:itemId]];
    return scenario;
}

+ (id)storagePoolVolumeScenarioToGoBackToStoragePools {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:@"Back to List of StoragePools"];
    NSString *backButtonLabel = @"StoragePools";
    [scenario addStep:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:backButtonLabel]];
    [scenario addStep:[KIFTestStep stepToTapViewWithAccessibilityLabel:backButtonLabel]];
    return scenario;
}


@end
