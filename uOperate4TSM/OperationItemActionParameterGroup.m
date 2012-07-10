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

#pragma mark NSCopying protocoll
- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    
    if (copy) {
        [copy setParameters:[[NSMutableArray alloc] initWithArray:self.parameters copyItems:YES]];
        
        // Set primitives
        [copy setTitle:self.title];
        [copy setInformation:self.information];
        // we don't want a copy of the pointer
        [copy setOperationItemAction:self.operationItemAction];
        
//        XLog(@"copy : %@", [copy title]);        
    }
    return copy;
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
