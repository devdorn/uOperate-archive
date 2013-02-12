//
//  OperationItemRefreshPostRequest.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 01.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface OperationItemRefreshPostRequest : NSObject
@property (nonatomic, strong) NSDictionary *itemKeys;
@property (nonatomic) OperationItemType operationItemType;
- (id)initWithItemIdentifier:(NSDictionary *)itemKeys andType:(OperationItemType) type;
@end

@interface OperationItemRefreshPostRequestWrapper : NSObject
@property (nonatomic, strong) NSMutableArray *operationItems;
@end
