//
//  OperationItemRefreshPostRequest.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 01.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "OperationItemRefreshPostRequest.h"

@implementation OperationItemRefreshPostRequest
- (id)initWithItemIdentifier:(id)itemId andType:(OperationItemType)type {
    self = [super init];
    if (self) {
        self.itemId = itemId;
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

