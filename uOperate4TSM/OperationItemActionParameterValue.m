//
//  OperationItemActionParameterValue.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParameterValue.h"

@implementation OperationItemActionParameterValue

@synthesize operationItemActionParameter = _operationItemActionParameter;

@synthesize type = _type;
@synthesize value = _value;
@synthesize availableVersionRange = _availableVersionRange;
@synthesize required = _required;
@synthesize defaultValue = _defaultValue;
@synthesize disabled = _disabled;

- (id)initWithType:(NSString *)type value:(id)value andVersionRange:(SoftwareVersionRange)versionRange {
    self = [super init];
    
    if (self) {
        _type = type;
        _value = value;
        _availableVersionRange = versionRange;
        _required = NO;
        _defaultValue = NO;
    }

    return self;
}

- (id)initWithType:(NSString *)type value:(id)value andOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    
    self = [super init];
    
    if (self) {
        _type = type;
        _value = value;
        _operationItemActionParameter = operationItemActionParameter;
        _availableVersionRange = MAX_SOFTWARE_VERSION_RANGE;
        _required = NO;
        _defaultValue = NO;
    }
    
    return self;
}


@end
