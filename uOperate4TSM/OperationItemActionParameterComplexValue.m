//
//  OperationItemActionParameterComplexValue.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParameterComplexValue.h"
#import "OperationItemActionParameterValue.h"

@implementation OperationItemActionParameterComplexValue

@synthesize operationItemActionParameters = _operationItemActionParameters;
@synthesize operationItemActionParameterValues = _operationItemActionParameterValues;

#pragma mark NSCopying 

- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    
    if (copy) {
        [copy setOperationItemActionParameters:[[NSMutableArray alloc] initWithArray:self.operationItemActionParameters copyItems:YES]];
        [copy setOperationItemActionParameterValues:[[NSMutableArray alloc] initWithArray:self.operationItemActionParameterValues copyItems:YES]];
    }
    return copy;
}

#pragma mark - NSCoding

- (void)encodeWithCoder:(NSCoder *)encoder {
    [encoder encodeObject:self.operationItemActionParameters forKey:@"operationItemActionParameters"];
    [encoder encodeObject:self.operationItemActionParameterValues forKey:@"operationItemActionParameterValues"];
}

- (id)initWithCoder:(NSCoder *)decoder {
    if((self = [super init])) {
        self.operationItemActionParameters = [decoder decodeObjectForKey:@"operationItemActionParameters"];
        self.operationItemActionParameterValues = [decoder decodeObjectForKey:@"operationItemActionParameterValues"];
    }
    return self;
}

// only for convenients
- (void)setOperationItemActionParameterValue:(OperationItemActionParameterValue *)parameterValue {
    if (!parameterValue || !parameterValue.content) {
        [[self operationItemActionParameterValues] removeAllObjects];        
        return;
    }
    
    if (![self operationItemActionParameterValues]) {
        [self setOperationItemActionParameterValues:[NSMutableArray arrayWithObject:parameterValue]];
    } else {
        [[self operationItemActionParameterValues] removeAllObjects];
        [[self operationItemActionParameterValues] addObject:parameterValue];
    }
}

- (OperationItemActionParameterValue *)operationItemActionParameterValue {
    if ([self operationItemActionParameterValues] && [self.operationItemActionParameterValues count] > 0) {
        return [[self operationItemActionParameterValues] objectAtIndex:0];
    }
    return nil;
}

- (NSString *)description {
    NSString *result = @"\nValues = ";
    
    for (OperationItemActionParameterValue *val in self.operationItemActionParameterValues) {
        result = [result stringByAppendingFormat:@"\nOperationItemActionParameterValue = %@\n", val];
    }

    for (OperationItemActionParameter *param in self.operationItemActionParameters) {
        result = [result stringByAppendingFormat:@"\nOperationItemActionParameter = %@\n", param];
    }
    
    return result;
}

@end
