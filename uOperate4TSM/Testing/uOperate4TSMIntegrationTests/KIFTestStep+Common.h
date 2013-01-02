//
//  KIFTestStep+Additions.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "KIFTestStep.h"

@interface KIFTestStep (Common)

+ (NSArray *)stepsToReset;
+ (NSArray *)stepsToEnsureServerList;
+ (NSArray *)stepsToEnsureOperationalPanel;
+ (NSArray *)stepsToTapDoneOnKeyboard;
+ (NSArray *)stepsToOpenActionSheet;
+ (NSArray *)stepsToOpenActionPropertiesForAction:(NSString *)actionName;
+ (NSArray *)stepsToEnsureListForOperationItemMenue:(NSString *)menueName withServer:(NSString *)serverId;

+ (id)stepToTestNotNilAndNotEmpty:(id)value;
+ (id)descriptionStepWithText:(NSString *)description;

@end