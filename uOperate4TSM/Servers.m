//
//  Servers.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.11.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Servers.h"

@implementation Servers

- (id)init {
    self = [super init];
    if (self) {
        self.servers = [[NSMutableArray alloc] init];
        //  self.status = [[RequestResultStatus alloc] init];
    }
    return self;
}

@end
