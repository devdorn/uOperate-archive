//
//  OperationItemActionParameterGroup.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 27.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParameterGroup.h"

@implementation OperationItemActionParameterGroup

@synthesize operationItemAction = _operationItemAction;

@synthesize title = _title;
@synthesize description = _description;
@synthesize parameters = _parameters;

- (id)initWithTitle:(NSString *)title description:(NSString *)description andParameters:(NSMutableArray *)parameters {
    self = [super init];
    if (self) {
        _title = title;
        _description = description;
        _parameters = parameters;
    }
    return self;
}

- (id)initWithTitle:(NSString *)title description:(NSString *)description Parameters:(NSMutableArray *)parameters andOperationItemAction:(OperationItemAction *)operationItemAction {
    self = [super init];
    if (self) {
        _title = title;
        _description = description;
        _parameters = parameters;
        _operationItemAction = operationItemAction;
    }
    return self;
}

@end
