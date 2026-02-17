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
+ (NSArray *)stepsToCloseActionSheet;
+ (NSArray *)stepsToClosePopOver;
+ (NSArray *)stepsToOpenActionPropertiesForAction:(NSString *)actionName;
+ (NSArray *)stepsToEnsureListForOperationItemMenue:(NSString *)menueName withServer:(NSString *)serverId;
+ (NSArray *)stepsToEnsureListForOperationItemWithMenue:(NSString *)menueName withSubMenueName:(NSString *)subMenueName
                                             withServer:(NSString *)serverId;

+ (id)stepToCancelParameterEditing;
+ (NSArray *)stepsToExecuteActionWithParameter;
+ (NSArray *)stepsToDoneActionParameterValue;
+ (NSArray *)stepsToCancelActionParameterValue;
+ (NSArray *)stepsToChangeListValueForParameter:(NSString *)parameterName withValue:(NSString *)value;
+ (NSArray *)stepsToChangeListValueForParameter:(NSString *)parameterName withValue:(NSString *)value andDone:(BOOL)done;
+ (NSArray *)stepsForIPhoneToGetBackToServerMenueFromOperationalPanelWithServer:(NSString *)currentServer;
+ (NSArray *)stepsForIPhoneToGetBackToServerMenueFromOperationalPanelWithServer:(NSString *)currentServer withSubMenue:(NSString *)subMenueName;
+ (NSArray *)stepsToSortOperationItemListByColumn:(NSString *)column withDirection:(SortDirection)sortDirection;

+ (id)stepToTestNotNilAndNotEmpty:(id)value;
+ (id)descriptionStepWithText:(NSString *)description;

@end