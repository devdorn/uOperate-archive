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
@class OperationItemActionParameterComplexValue;
@class OperationItemAction;
@class BaseOperationItem;

#define kStaticListParameter @"StaticListParameter"
#define kDynamicListParameter @"DynamicListParameter"
#define kNumericParameter @"NumericParameter"
#define kStringParameter @"StringParameter"
#define kTextParameter @"TextParameter"
#define kCustomControlParameter @"CustomControlParameter"

#define kDataSourceKeyServerList @"ServerList"
#define kDataSourceKeyLibraryList @"LibraryList"
#define kDataSourceKeyStoragePoolList @"StoragePoolList"
#define kDataSourceKeyDeviceClassList @"DeviceClassList"
#define kDataSourceKeyGroupMemberNameList @"GroupMemberNameList"
#define kDataSourceKeyDomainList @"DomainList"

@interface OperationItemActionParameter : NSObject <NSCopying, NSCoding>


@property (nonatomic, weak) OperationItemActionParameterGroup *operationItemActionParameterGroup;

@property (nonatomic) NSString *type;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *information;
// should be alway first position (0) if negativ, default value "not set"
@property (nonatomic) NSInteger defaultValueIndex;
@property (nonatomic, getter = isRequired) BOOL required;
@property (nonatomic, strong) NSMutableArray *possibleValues;
@property (nonatomic, strong, readonly) NSArray *visiblePossibleValues;
@property (nonatomic, strong) OperationItemActionParameterComplexValue *parameterValue;
@property (nonatomic, strong) SoftwareVersionRange *availableVersionRange;
@property (nonatomic, getter = isDisabled) BOOL disabled;
@property (nonatomic, getter = isHidden) BOOL hidden;
@property (nonatomic, getter = shouldSaveParameterValuesForOperationItems) BOOL saveParameterValuesForOperationItems;
@property (nonatomic, copy) NSString * dataSourceKey;
@property (nonatomic, strong) NSArray *validationExpressions;
@property (nonatomic, copy) NSString *customValuesControllerName;
@property (nonatomic, getter = isRootParameter) BOOL rootParameter;
@property (nonatomic, copy) NSString *keyForUserDefaults;
@property (nonatomic, readonly) NSArray *operationItems;
@property (nonatomic, getter = hasValidParameterValue) BOOL validParameterValue;
@property (nonatomic, getter = isUpdateActionParameterValue) BOOL updateActionParameterValue;
@property (nonatomic, copy) NSString *updatePropertyName;
@property (nonatomic) NSInteger maxDynamicListValueSelection;
@property (nonatomic, getter = isNamelesParameter) BOOL namelesParameter;
@property (nonatomic) BOOL withSpacesQuoted;

@property (nonatomic, readonly) BOOL hasContent;
@property (nonatomic) id content;

- (NSString *)executionCommand;

- (id)initWithName:(NSString *)name type:(NSString *)type andOperationItemActionParameterGroup:(OperationItemActionParameterGroup *)operationItemActionParameterGroup;

- (void)saveAsUserDefault;
- (void)deleteUserDefaultData;
- (BOOL)isManualParameterType;

- (NSString *)generateKeyForCurrentParameterWithAction:(OperationItemAction *)action 
                                      andOperationItem:(BaseOperationItem *)operationItem;

- (OperationItemActionParameterValue *)operationItemActionParameterValidValueAtIndex:(NSUInteger)index;
- (OperationItemActionParameterValue *)operationItemActionParameterDefaultValue;
- (OperationItemActionParameterValue *)operationItemActionValueWithContent:(NSString *)content;
- (void)operationItemActionValueWithContent:(NSString *)content isVisible:(BOOL)isVisible;

- (OperationItemActionParameter *)operationItemActionParameterWithValue:(OperationItemActionParameter *)param;
- (void)cleanValues;

@end
