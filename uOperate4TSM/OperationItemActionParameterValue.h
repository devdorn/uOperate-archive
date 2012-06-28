//
//  OperationItemActionParameterValue.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class OperationItemActionParameter;

@interface OperationItemActionParameterValue : NSObject

@property (nonatomic, weak) OperationItemActionParameter *operationItemActionParameter;
// to indicate custom controls?
@property (nonatomic, copy) NSString *type;
@property (nonatomic, strong) id value;
@property (nonatomic) SoftwareVersionRange availableVersionRange;
@property (nonatomic, getter = isRequired) BOOL required;
@property (nonatomic, getter = isDefaultValue) BOOL defaultValue;
@property (nonatomic, getter = isDisabled) BOOL disabled;

- (id)initWithType:(NSString *)type value:(id)value andVersionRange:(SoftwareVersionRange)versionRange;

- (id)initWithType:(NSString *)type value:(id)value andOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;

@end
