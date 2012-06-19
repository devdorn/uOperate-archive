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
@synthesize value = _value;

- (id)init {
    self = [super init];
    if (self) {
        _defaultValueIndex  = 0;
    }
    return self;
}

@end
