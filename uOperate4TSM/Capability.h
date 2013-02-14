//
//  Capabilities.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 27.11.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//
#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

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
@property (nonatomic, strong) NSDictionary *itemKeys;
@property (nonatomic) OperationItemType operationItemType;

- (id)initWithItemIdentifier:(NSDictionary *)itemKeys andType:(OperationItemType) type;
@end
