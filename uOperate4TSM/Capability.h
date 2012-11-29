//
//  Capabilities.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 27.11.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//
#import <Foundation/Foundation.h>
#import "OperationItem.h"

typedef enum {
    CapabilityPartAction = 0,
    CapabilityPartMenuItem = 1,
    CapabilityPartMenuGroup = 2
}CapabilityPart;

@interface Capability : NSObject

@property (nonatomic) int identifier;

- (id)initWithIdentifier:(int)identifier;

@end


@interface CapabilityPostRequestWrapper : NSObject
@property (nonatomic, strong) NSMutableArray *list;
@end

@interface CapabilityPostRequest : NSObject
@property (nonatomic, strong) id itemId;
@property (nonatomic) OperationItemType operationItemType;

- (id)initWithItemIdentifier:(id)itemId andType:(OperationItemType) type;
@end
