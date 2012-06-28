//
//  OperationItemActionParameterValue.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParameterValue.h"

@implementation OperationItemActionParameterValue

@synthesize identifier = _identifier;
@synthesize parameterIdentifier = _parameterIdentifier;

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

@end
