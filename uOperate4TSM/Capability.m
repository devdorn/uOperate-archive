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

@implementation CapabilityPostRequestWrapper

- (id)init {
    self = [super init];
    if (self) {
        self.list = [[NSMutableArray alloc] init];
    }
    return self;
}

@end

@implementation CapabilityPostRequest

- (id)initWithItemIdentifier:(id)itemId andType:(OperationItemType)type {
    self = [super init];
    if (self) {
        self.itemId = itemId;
        self.operationItemType = type;
    }
    return self;
}
@end

