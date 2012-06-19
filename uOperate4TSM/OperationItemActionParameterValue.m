//
//  OperationItemActionParameterValue.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParameterValue.h"

@implementation OperationItemActionParameterValue

@synthesize type = _type;
@synthesize value = _value;
@synthesize availableVersionRange = _availableVersionRange;

- (id)initForVersionRange:(SoftwareVersionRange)versionRange withType:(OperationItemActionParameterValueType)type andValue:(id)value {
    self = [super init];
    
    if (self) {
        _type = type;
        _value = value;
        _availableVersionRange = versionRange;
    }
    
    return self;
}

@end
