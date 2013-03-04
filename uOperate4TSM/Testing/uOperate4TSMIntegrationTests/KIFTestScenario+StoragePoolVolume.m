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
    
    return scenario;
}

+ (id)storagePoolVolumeScenarioToTestDetailLabelsForItem:(NSString *)itemId {
     KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test detail labels for itemId %@", itemId]];
    
    return scenario;
}

+ (id)storagePoolVolumeScenarioToTestDependentActionsWithOperationItem:(NSString *)itemId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:[NSString stringWithFormat:@"Test dependent actions for storagePoolvolume item %@", itemId]];
    return scenario;
}

@end
