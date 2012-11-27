//
//  Capabilities.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 27.11.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Capability.h"

@implementation Capability

- (id)initWithIdentifier:(int)identifier{
    self = [super init];
    if (self) {
        self.identifier = identifier;
    }
    return self;
}

@end
