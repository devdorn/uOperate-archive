//
//  OperationItemActionParameterValue.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface OperationItemActionParameterValue : NSObject

- (id)initWithType:(NSString *)type value:(id)value andVersionRange:(SoftwareVersionRange)versionRange;

@property (nonatomic) int identifier;
@property (nonatomic) int parameterIdentifier;

// to indicate custom controls?
@property (nonatomic, copy) NSString *type;
@property (nonatomic, strong) id value;
@property (nonatomic) SoftwareVersionRange availableVersionRange;
@property (nonatomic, getter = isRequired) BOOL required;
@property (nonatomic, getter = isDefaultValue) BOOL defaultValue;
@property (nonatomic, getter = isDisabled) BOOL disabled;

@end
