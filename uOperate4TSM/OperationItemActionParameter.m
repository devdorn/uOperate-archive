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

@synthesize operationItemActionParameterGroup = _operationItemActionParameterGroup;

@synthesize defaultValueIndex = _defaultValueIndex;
@synthesize name = _name;
@synthesize possibleValues = _possibleValues;
@synthesize parameterValues = _parameterValues;
@synthesize availableVersionRange = _availableVersionRange;
@synthesize type = _type;
@synthesize required = _required;
@synthesize disabled = _disabled;
@synthesize hidden = _hidden;
@synthesize description = _description;

- (id)initWithName:(NSString *)name type:(NSString *)type andOperationItemActionParameterGroup:(OperationItemActionParameterGroup *)operationItemActionParameterGroup {
    self = [super init];
    if (self) {
        _name = name;
        _type = type;
        _operationItemActionParameterGroup = operationItemActionParameterGroup;
        _defaultValueIndex  = 0;
        _availableVersionRange = MAX_SOFTWARE_VERSION_RANGE;
        _required = NO;
        _disabled = NO;
        _hidden = NO;
        
    }
    return self;
}

#pragma mark NSCopying protocoll
- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    
    if (copy) {
        [copy setPossibleValues:[[NSMutableArray alloc] initWithArray:self.possibleValues copyItems:YES]];
        [copy setParameterValues:[[NSMutableArray alloc] initWithArray:self.parameterValues copyItems:YES]];
        
        // Set primitives
        [copy setName:self.name];
        [copy setDefaultValueIndex:self.defaultValueIndex];
        [copy setAvailableVersionRange:self.availableVersionRange];
        [copy setType:self.type];
        [copy setRequired:self.required];
        [copy setDisabled:self.disabled];
        [copy setHidden:self.hidden];
        [copy setDescription:self.description];
    }
    return copy;
}

- (NSString *)executionCommand {
    NSString *result;
    NSMutableArray *tmpArray = [[NSMutableArray alloc] init];
    for (OperationItemActionParameterValue *val in self.parameterValues) {
        if (val.content) {
            [tmpArray addObject:val.content];
        }
    }
    
    if ([tmpArray count] > 0) {
        result = [NSString stringWithFormat:@"%@ = %@", self.name, [tmpArray componentsJoinedByString:@", "]];
    }
    
    return result;
}

- (BOOL)isDisabled {
    if (self.possibleValues.count > 0 && self.validPossibleValues.count == 0) {
        _disabled = YES;
    }
    return _disabled;
}

- (void)clearValues {
    self.parameterValues = nil;
}

- (void)setDisabled:(BOOL)disabled {
    _disabled = disabled;
    if (_disabled) {
        [self clearValues];
    }
}

- (NSArray *)validPossibleValues {
    NSArray *valid =  [_possibleValues 
                       filteredArrayUsingPredicate:[NSPredicate 
                                                    predicateWithFormat:@"isHidden == NO"]];
    return valid;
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

- (OperationItemActionParameterValue *)operationItemActionParameterValidValueAtIndex:(NSUInteger)index {
    if ([self validPossibleValues] && (index < [[self validPossibleValues] count])) {
        return [[self validPossibleValues] objectAtIndex:index];
    }
    return nil;
}

- (OperationItemActionParameterValue *)operationItemActionParameterDefaultValue {
    if ([self defaultValueIndex] >= 0 
        && ([self defaultValueIndex] < ([[self possibleValues] count]))) {
        OperationItemActionParameterValue *value =  [[self possibleValues] objectAtIndex:[self defaultValueIndex]];
        if (value.isHidden) {
            return nil;
        }
        return value;
    }
    return nil;
}

@end
