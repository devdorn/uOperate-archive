//
//  KIFTestScenario+StoragePool.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "KIFTestScenario.h"

@interface KIFTestScenario (StoragePool)
+ (id)storagePoolScenarioToTestPropertiesForAction:(NSString *)actionName withOperationItem:(NSString *)itemId;
+ (id)storagePoolScenarioToTestDetailLabelsForItem:(NSString *)itemId;
+ (id)storagePoolScenarioToTestDependentActionsWithOperationItem:(NSString *)itemId;
@end
