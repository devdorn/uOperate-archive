//
//  OperationItemAction.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemAction.h"

@implementation OperationItemAction

@synthesize parameters = _parameters;
@synthesize name = _name;
@synthesize title = _title;
@synthesize operationItems = _operationItems;
@synthesize availableVersionRange = availableVersionRange;

- (id)initForVersionRange:(SoftwareVersionRange)versionRange {
    self = [super init];
    if (self) {
            // TODO!
    }
    return self;
}

- (NSString*)executionCommand {
    // TBD!
    return [NSString stringWithFormat:@"%@ %@", 
            [self name], 
            ([_operationItems count] > 1) ? @"" : [[_operationItems objectAtIndex:0] title]];
}

- (BOOL)isParameterless {
    return ((![self parameters]) || ([[self parameters] count] == 0));
}

- (NSMutableArray *)operationItems {
    if (!_operationItems) {
        _operationItems = [[NSMutableArray alloc] init];
    }
    return _operationItems;
}

- (NSMutableArray *)parameters {
    if (!_parameters) {
        _parameters = [[NSMutableArray alloc] init];
    }
    return _parameters;
}

- (OperationItemActionParameter *)operationItemActionParameterAtIndex:(NSUInteger)index {
    return [[self parameters] objectAtIndex:index];
}

@end
