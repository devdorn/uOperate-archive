//
//  OperationItemActionParameter.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParameter.h"

@implementation OperationItemActionParameter

@synthesize defaultValueIndex = _defaultValueIndex;
@synthesize name = _name;
@synthesize possibleValues = _possibleValues;
@synthesize parameterValue = _parameterValue;
@synthesize availableVersionRange = _availableVersionRange;
@synthesize type = _type;
@synthesize required = _required;

- (id)initWithType:(NSString *)type andVersionRange:(SoftwareVersionRange)versionRange {
    self = [super init];
    if (self) {
        _type = type;
        _defaultValueIndex  = 0;
        _availableVersionRange = versionRange;
        _required = NO;
    }
    return self;
}


@end
