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
        operationsProcessStore = [[OperationsProcessStore alloc] init];
    }
    return operationsProcessStore;
}

- (NSMutableArray *)fetchCurrentProcessesForOperationItem:(OperationItem *)operationItem {
    return [self dummyEntriesWithOperationItem:operationItem];
}

- (NSMutableArray *)fetchCurrentProcessesForOperationItemType:(OperationItemType)operationItemType 
                                                startedByUser:(User *)user {
    return [self dummyEntriesWithOperationItemType:operationItemType];
}

- (NSMutableArray *)dummyEntriesWithOperationItemType:(OperationItemType)operationItemType {
    NSMutableArray *result = [[NSMutableArray alloc]init];
    for (int i = 0; i < 5; i++) {
        OperationItemActionLogEntry *entry = [[OperationItemActionLogEntry alloc] init];
        entry.actionStatus = OperationItemActionStatusRunning;
        entry.operationItemName = [NSString stringWithFormat:@"Entries by User and type= %d", operationItemType];
        entry.operationItemActionName = @"dummy action";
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
        entry.operationItemActionName = @"audit library";
        [result addObject:entry];
    }
    return result;
}

@end
