//
//  OperationItemRefreshPostRequest.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 01.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "OperationItemRefreshPostRequest.h"

@implementation OperationItemRefreshPostRequest
- (id)initWithItemIdentifier:(NSDictionary *)itemKeys andType:(OperationItemType)type {
    self = [super init];
    if (self) {
        self.itemKeys = itemKeys;
        self.operationItemType = type;
    }
    return self;
}
@end


@implementation OperationItemRefreshPostRequestWrapper
- (id)init {
    self = [super init];
    if (self) {
        self.operationItems = [[NSMutableArray alloc] init];
    }
    return self;
}
@end

