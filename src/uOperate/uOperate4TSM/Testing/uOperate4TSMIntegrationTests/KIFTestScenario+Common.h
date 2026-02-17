//
//  NSObject+KIFTestScenario_Addition.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "KIFTestScenario.h"

@interface KIFTestScenario (Common)

+ (id)scenarioToReset;
+ (id)scenarioToTestSettingsPopUp;
+ (id)scenarioToShowPropertiesForAction:(NSString *)actionName withServer:(NSString *)serverId;
+ (id)scenarioToShowOperationItemListForMenueName:(NSString *)menueName withServer:(NSString *)serverId;
+ (id)scenarioToShowOperationItemListForMenueName:(NSString *)menueName withSubMenue:(NSString *)subMenueName withServer:(NSString *)serverId;
+ (id)scenarionToSortListWithName:(NSString *)name byColumn:(NSString *)column withDirection:(SortDirection)sortDirection;

@end
