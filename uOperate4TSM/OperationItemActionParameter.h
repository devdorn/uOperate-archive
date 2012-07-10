//
//  OperationItemActionParameter.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class OperationItemActionParameterValue;
@class OperationItemActionParameterGroup;
@class SoftwareVersionRange;

#define kStaticListParameter @"StaticListParameter"
#define kStaticListCustomCellParameter @"StaticListCustomCellParameter"
#define kDynamicListParameter @"DynamicListParameter"
#define kNumericParameter @"NumericParameter"
#define kStringParameter @"StringParameter"
#define kCustomControlParameter @"CustomControlParameter"

#define kDataSourceKeyServerList @"ServerList"

@interface OperationItemActionParameter : NSObject <NSCopying> 

@property (nonatomic, weak) OperationItemActionParameterGroup *operationItemActionParameterGroup;

// to indicate custom controls?
@property (nonatomic) NSString *type;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *information;
// should be alway first position (0) if negativ, default value "not set"
@property (nonatomic) NSInteger defaultValueIndex;
@property (nonatomic, getter = isRequired) BOOL required;
@property (nonatomic, strong) NSMutableArray *possibleValues;
@property (nonatomic, strong, readonly) NSArray *validPossibleValues;
@property (nonatomic, strong) SoftwareVersionRange *availableVersionRange;
@property (nonatomic, getter = isDisabled) BOOL disabled;
@property (nonatomic, getter = isHidden) BOOL hidden;
@property (nonatomic, getter = shouldSaveParameterValuesForOperationItems) BOOL saveParameterValuesForOperationItems;
@property (nonatomic, strong) NSMutableArray *parameterValues;
@property (nonatomic, copy) NSString * dataSourceKey;
@property (nonatomic, copy) NSString *validationExpression;
@property (nonatomic, copy) NSString *customValuesControllerName;

- (NSString *)keyForCurrentParameter;
- (void)setParameterValue:(OperationItemActionParameterValue *)selectedItem; 
- (OperationItemActionParameterValue *)parameterValue;
- (void)clearValues;
- (NSString *)executionCommand;

- (id)initWithName:(NSString *)name type:(NSString *)type andOperationItemActionParameterGroup:(OperationItemActionParameterGroup *)operationItemActionParameterGroup;

-(void)saveValuesAsUserDefault;

//- (OperationItemActionParameterValue *)operationItemActionParameterValueAtIndex:(NSUInteger)index;
- (OperationItemActionParameterValue *)operationItemActionParameterValidValueAtIndex:(NSUInteger)index;
- (OperationItemActionParameterValue *)operationItemActionParameterDefaultValue;

@end
