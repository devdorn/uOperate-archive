//
//  OperationItemActionParameterGroup.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 27.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParameterGroup.h"
#import "OperationItemAction.h"

@implementation OperationItemActionParameterGroup

@synthesize operationItemAction = _operationItemAction;

@synthesize title = _title;
@synthesize information = _description;
@synthesize parameters = _parameters;

- (id)initWithTitle:(NSString *)title description:(NSString *)description andOperationItemAction:(OperationItemAction *)operationItemAction {
    self = [super init];
    if (self) {
        _title = title;
        _description = description;
        _operationItemAction = operationItemAction;
    }
    return self;
}

#pragma mark NSCopying 

- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    
    if (copy) {
        [copy setParameters:[[NSMutableArray alloc] initWithArray:self.parameters copyItems:YES]];
        
        // Set primitives
        [copy setTitle:self.title];
        [copy setInformation:self.information];
        // we can't make a deep copy because we have an infinite loop
        // pointer must be set from the parent (OperationItemAction in this case)
        // [copy setOperationItemAction:self.operationItemAction];
        
        // re-set the Pointer for children
        for (OperationItemActionParameter *param in ((OperationItemActionParameterGroup *)copy).parameters) {
            param.operationItemActionParameterGroup = copy;
        }
        
//        XLog(@"copy : %@", [copy title]);        
    }
    return copy;
}


- (NSMutableArray *)visibleParameters {
   return [[self.parameters filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"isHidden == NO"]] mutableCopy];
}

//#pragma mark -
//
//- (BOOL)isEqual:(id)object {
//    if (![object isKindOfClass:[OperationItemActionParameterGroup class]]) {
//        return NO;
//    }
//    // TODO!!!
//    return YES;
//    
//    //    BOOL result = [self.type isEqualToString:val.type];
//    //    result &= [self.title isEqual:val.title];
//    //    
//    //    return result;
//    
//}


@end
