//
//  Servers.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.11.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "TsmServers.h"

@implementation TsmServers

- (id)init {
    self = [super init];
    if (self) {
        self.list = [[NSMutableArray alloc] init];
    }
    return self;
}

@end
