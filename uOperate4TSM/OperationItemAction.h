//
//  OperationItemAction.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItemActionParameter.h"

@class OperationItem;
@class SoftwareVersionRange;

@interface OperationItemAction : NSObject <NSCopying> 

@property (nonatomic) NSInteger identifier;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, strong) NSMutableArray *parameterGroups;
@property (nonatomic, getter = isHidden) BOOL hidden;
@property (nonatomic) BOOL needOperationItem;
@property (nonatomic, strong) NSArray *operationItems;
@property (nonatomic, strong) SoftwareVersionRange *availableVersionRange;

- (NSString *)executionCommand;
- (BOOL)isParameterless;

- (id)initWithName:(NSString *)name title:(NSString *)title operationItems:(NSArray *)operationItems andIdentifier:(NSInteger)indentifier;

- (OperationItemActionParameter *)operationItemActionParameterAtIndexPath:(NSIndexPath *)indexPath;
- (NSUInteger)numberOfParametersInGroupAtIndex:(NSUInteger)index;
- (OperationItemActionParameter *)operationItemActionParameterForName:(NSString *)name;

- (void)saveChoosenParameterValuesAsUserDefault;

@end
