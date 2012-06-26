//
//  OperationsProcessStore.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItem.h"
#import "User.h"

@interface OperationsProcessStore : NSObject

+ (OperationsProcessStore *)sharedStore;

- (NSMutableArray *)fetchCurrentProcessesForOperationItem:(OperationItem *)operationItem;
- (NSMutableArray *)fetchCurrentProcessesForOperationItemType:(OperationItemType)operationItemType startedByUser:(User *)user;

@end
