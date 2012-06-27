//
//  OperationsProcessStore.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationsProcessStore.h"
#import "OperationItemActionLogEntry.h"

@implementation OperationsProcessStore

+ (OperationsProcessStore *)sharedStore {
    static OperationsProcessStore *operationsProcessStore = nil;
    if (!operationsProcessStore) {
        operationsProcessStore = [[super allocWithZone:NULL] init];
    }
    return operationsProcessStore;
}

// Apple suggestion for singleton
+ (id)allocWithZone:(NSZone *)zone {
    return [self sharedStore];
}

// we don't want to generate multiple copies of the singleton.
- (id)copyWithZone:(NSZone *)zone {
    return self;
}

- (NSMutableArray *)fetchCurrentProcessesForOperationItem:(OperationItem *)operationItem {
    return [self dummyEntriesWithOperationItem:operationItem];
}

- (NSMutableArray *)fetchCurrentProcessesForOperationItemType:(OperationItemType)operationItemType 
                                                startedByUser:(User *)user {
    return [self dummyEntriesWithOperationItemType:operationItemType andUser:user];
}

- (NSMutableArray *)dummyEntriesWithOperationItemType:(OperationItemType)operationItemType andUser:(User *)user {
    NSMutableArray *result = [[NSMutableArray alloc]init];
    for (int i = 0; i < 5; i++) {
        OperationItemActionLogEntry *entry = [[OperationItemActionLogEntry alloc] init];
        entry.actionStatus = OperationItemActionStatusRunning;
        entry.operationItemName = [NSString stringWithFormat:@"Entries by User=%@ and type=%d", user.username,  operationItemType];
        entry.operationItemActionName = [NSString stringWithFormat:@"dummy action %d", i];
        if (i % 2 == 0) {
            entry.actionStatus = OperationItemActionStatusWaiting;
        } else {
            entry.actionStatus = OperationItemActionStatusRunning;
        }
        
        [result addObject:entry];
    }
    return result;
}


- (NSMutableArray *)dummyEntriesWithOperationItem:(OperationItem *)operationItem {
    NSMutableArray *result = [[NSMutableArray alloc]init];
    for (int i = 0; i < 5; i++) {
        OperationItemActionLogEntry *entry = [[OperationItemActionLogEntry alloc] init];
        entry.actionStatus = OperationItemActionStatusRunning;
        entry.operationItemName = operationItem.title;
        entry.operationItemActionName = [NSString stringWithFormat:@"audit library %d", i];
        
        if (i % 2 == 0) {
            entry.actionStatus = OperationItemActionStatusWaiting;
        } else {
            entry.actionStatus = OperationItemActionStatusRunning;
        }
        
        [result addObject:entry];
    }
    return result;
}

@end
