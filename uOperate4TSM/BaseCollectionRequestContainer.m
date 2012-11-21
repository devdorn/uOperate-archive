//
//  BaseCollectionRequestContainer.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.11.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseCollectionRequestContainer.h"

@implementation BaseCollectionRequestContainer

- (id)init {
    self = [super init];
    if (self) {
        self.collection = [[NSMutableArray alloc] init];
      //  self.status = [[RequestResultStatus alloc] init];
    }
    return self;
}

@end
