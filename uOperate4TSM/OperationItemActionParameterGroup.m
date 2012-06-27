//
//  OperationItemActionParameterGroup.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 27.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParameterGroup.h"

@implementation OperationItemActionParameterGroup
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

- (BOOL)showGroupHeader {
    return self.title.length > 0;
}

@end
