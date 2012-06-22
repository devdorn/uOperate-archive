//
//  OperationItemActionParameter.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
@implementation OperationItemActionParameter

@synthesize defaultValueIndex = _defaultValueIndex;
@synthesize name = _name;
@synthesize possibleValues = _possibleValues;
@synthesize parameterValues = _parameterValues;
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

- (NSMutableArray *)possibleValues {
    if (!_possibleValues) {
        _possibleValues = [[NSMutableArray alloc] init];
    }
    return _possibleValues;
}

- (NSMutableArray *)parameterValues {
    if (!_parameterValues) {
        _parameterValues = [[NSMutableArray alloc] init];
    }
    return _parameterValues;
}

- (void)setParameterValue:(OperationItemActionParameterValue *)parameterValue {
    if (!parameterValue) {
        [[self parameterValues] removeAllObjects];        
        return;
    }

    if (![self parameterValues]) {
        [self setParameterValues:[NSMutableArray arrayWithObject:parameterValue]];
    } else {
        [[self parameterValues] removeAllObjects];
        [[self parameterValues] addObject:parameterValue];
    }
}

- (OperationItemActionParameterValue *)parameterValue {
    if ([self parameterValues] && [[self parameterValues] count] > 0) {
       return [[self parameterValues] objectAtIndex:0];
    }
    return nil;
}

- (OperationItemActionParameterValue *)operationItemActionParameterValueAtIndex:(NSUInteger)index {
    if ([self possibleValues] && (index < [[self possibleValues] count])) {
        return [[self possibleValues] objectAtIndex:index];
    }
    return nil;
}

- (OperationItemActionParameterValue *)operationItemActionParameterDefaultValue {
    if ([self defaultValueIndex] >= 0 
        && ([self defaultValueIndex] < ([[self possibleValues] count]))) {
        return [[self possibleValues] objectAtIndex:[self defaultValueIndex]];
    }
    return nil;
}

@end
