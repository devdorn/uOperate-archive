//
//  KIFTestScenario+StoragePoolVolume.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 04.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "KIFTestScenario.h"

@interface KIFTestScenario (StoragePoolVolume)

+ (id)storagePoolVolumeScenarioToTestPropertiesForAction:(NSString *)actionName withOperationItem:(NSString *)itemId;
+ (id)storagePoolVolumeScenarioToTestPropertiesForAction:(NSString *)actionName withOperationItem:(NSString *)itemId nonSelect:(BOOL)nonSelect;
+ (id)storagePoolVolumeScenarioToTestDetailLabelsForItem:(NSString *)itemId;
+ (id)storagePoolVolumeScenarioToTestDependentActionsWithOperationItem:(NSString *)itemId;
+ (id)storagePoolVolumeScenarioToSelectStoragePool:(NSString *)itemId;
+ (id)storagePoolVolumeScenarioToGoBackToStoragePools;

@end
