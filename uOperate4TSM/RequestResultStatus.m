//
//  ResultStatus.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.11.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "RequestResultStatus.h"

@implementation RequestResultStatus

- (id)init {
    self = [super init];
    if (self) {
        self.code = -1;
    }
    return self;
}

@end


