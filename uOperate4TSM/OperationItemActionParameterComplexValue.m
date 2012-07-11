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

#pragma mark NSCopying protocoll
- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    
    if (copy) {
        [copy setOperationItemActionParameters:[[NSMutableArray alloc] initWithArray:self.operationItemActionParameters copyItems:YES]];
        [copy setOperationItemActionParameterValues:[[NSMutableArray alloc] initWithArray:self.operationItemActionParameterValues copyItems:YES]];
    }
    return copy;
}

// only for convenients
- (void)setOperationItemActionParameterValue:(OperationItemActionParameterValue *)parameterValue {
    if (!parameterValue) {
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



@end
