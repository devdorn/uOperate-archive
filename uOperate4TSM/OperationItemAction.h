//
//  OperationItemAction.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItemActionParameter.h"

@class SoftwareVersionRange;

@interface OperationItemAction : NSObject <NSCopying> 

@property (nonatomic) NSInteger identifier;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, strong) NSMutableArray *parameterGroups;
@property (nonatomic, getter = isHidden) BOOL hidden;
@property (nonatomic, strong) NSArray *operationItems;
@property (nonatomic) NSInteger maxOperationItems;
@property (nonatomic, strong) SoftwareVersionRange *availableVersionRange;
@property (nonatomic, copy, readonly) NSString *executionCommand;
@property (nonatomic, copy, readonly) NSArray *executionCommands;
@property (nonatomic, copy) NSString *customPopUpController;
@property (nonatomic, getter = isUpdateAction) BOOL updateAction;
@property (nonatomic, getter = isCreateAction) BOOL createAction;
@property (nonatomic, getter = isDeleteAction) BOOL deleteAction;
@property (nonatomic, getter = shouldRefreshList) BOOL refreshList;
@property (nonatomic, getter = shouldRefreshSelected) BOOL refreshSelected;
@property (nonatomic, getter = isValidForExecution, readonly) BOOL validForExecution;


+ (NSMutableArray *)actionTitlesForSelectedItem:(NSArray *)selectedItems andPossibleActions:(NSArray *)actions andCapabilityList:(NSArray *)capabilities;

- (id)initWithName:(NSString *)name title:(NSString *)title operationItems:(NSArray *)operationItems andIdentifier:(NSInteger)indentifier;

- (BOOL)isParameterless;
- (NSMutableArray *)visibleParameterGroups;

- (OperationItemActionParameter *)operationItemActionParameterAtIndexPath:(NSIndexPath *)indexPath;
- (NSUInteger)numberOfParametersInGroupAtIndex:(NSUInteger)index;
- (OperationItemActionParameter *)operationItemActionParameterForName:(NSString *)name;

- (void)cleanValuesForParameters;
- (void)saveChoosenParameterValuesAsUserDefault;

@end
