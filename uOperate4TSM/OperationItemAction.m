//
//  OperationItemAction.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemAction.h"
#import "OperationItemActionParameterGroup.h"

@implementation OperationItemAction

@synthesize identifier = _identifier;
@synthesize parameterGroups = _parameterGroups;
@synthesize name = _name;
@synthesize title = _title;
@synthesize operationItems = _operationItems;
@synthesize availableVersionRange = availableVersionRange;
@synthesize disabled = _disabled;

- (id)initWithName:(NSString *)name title:(NSString *)title operationItems:(NSArray *)operationItems  andIdentifier:(NSInteger)indentifier {
    self = [super init];
    if (self) {
        _name = name;
        _title = title;
        _operationItems = operationItems;
        _identifier = indentifier;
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
    return ((![self parameterGroups]) || ([[self parameterGroups] count] == 0));
}

//- (NSMutableArray *)operationItems {
//    if (!_operationItems) {
//        _operationItems = [[NSMutableArray alloc] init];
//    }
//    return _operationItems;
//}

- (NSMutableArray *)parameterGroups {
    if (!_parameterGroups) {
        _parameterGroups = [[NSMutableArray alloc] init];
    }
    return _parameterGroups;
}

- (OperationItemActionParameter *)operationItemActionParameterAtIndexPath:(NSIndexPath *)indexPath {
    return [[[self.parameterGroups objectAtIndex:indexPath.section] parameters] objectAtIndex:indexPath.row];
}

- (NSUInteger)numberOfParametersInGroupAtIndex:(NSUInteger)index {
    return [[[self.parameterGroups objectAtIndex:index] parameters] count];
}

- (OperationItemActionParameter *)operationItemActionParameterForName:(NSString *)name {
    for (OperationItemActionParameterGroup *group in self.parameterGroups) {
        for (OperationItemActionParameter *param in group.parameters) {
            if ([param.name isEqualToString:name]) {
                return param;
            }
        }
    }
    return nil;
}

@end
