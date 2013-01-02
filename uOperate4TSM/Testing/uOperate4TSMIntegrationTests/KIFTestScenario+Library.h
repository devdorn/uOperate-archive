//
//  KIFTestScenario+Library.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "KIFTestScenario.h"

@interface KIFTestScenario (Library)

+ (id)libraryScenarioToTestLibraryTypeDependentActionsWithOperationItem:(NSString *)itemId andServer:(NSString *)serverId;
+ (id)libraryScenarioToTestPropertiesForAction:(NSString *)actionName withOperationItem:(NSString *)itemId andServer:(NSString *)serverId;

@end
