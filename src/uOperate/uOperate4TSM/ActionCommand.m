//
//  ActionCommand.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 27.11.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ActionCommand.h"

@implementation ActionCommand

- (id)initWithServerId:(NSString *)serverId andCommandString:(NSString *)commandString {
    self = [super init];
    if (self) {
        self.serverId = serverId;
        self.commandString = commandString;
    }
    return self;
}

- (NSString *)description {
    return [self toString];
}


@end
