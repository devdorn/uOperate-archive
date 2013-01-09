//
//  KIFTestScenario+Path.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "KIFTestScenario.h"

@interface KIFTestScenario (Path)

+ (id)pathScenarioToTestPropertiesForAction:(NSString *)actionName withOperationItem:(NSString *)itemId;

@end
