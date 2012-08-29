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
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        operationsProcessStore = [[super allocWithZone:NULL] init];
    });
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

- (NSString *)dummyDescription {
    return @"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce condimentum venenatis molestie. Aliquam pellentesque cursus augue eget ultricies. Donec gravida massa sit amet nisi lacinia vel semper libero hendrerit. Aenean eget diam vitae dui molestie commodo vel vitae sapien. Nullam at leo sed sapien dignissim convallis eget eleifend ipsum. Nunc ornare, diam eget faucibus adipiscing, tortor magna bibendum libero, ac hendrerit diam risus vitae diam. Donec elit enim, hendrerit eget adipiscing a, varius vel neque. Curabitur eget est nec arcu pellentesque pellentesque quis sit amet nunc. Proin velit risus, vehicula et venenatis laoreet, accumsan ac justo. Phasellus varius faucibus odio nec dapibus. Sed ac porttitor turpis. Morbi in nibh quis augue consequat hendrerit.";
}

- (NSMutableArray *)dummyEntriesWithOperationItemType:(OperationItemType)operationItemType andUser:(User *)user {
    NSMutableArray *result = [[NSMutableArray alloc]init];
    for (int i = 0; i < 5; i++) {
        OperationItemActionLogEntry *entry = [[OperationItemActionLogEntry alloc] init];

        entry.processId = [NSString stringWithFormat:@"37%d00", i];
        entry.processItemTitle = entry.processId;//[NSString stringWithFormat:@"Entries by User=%@ and type=%d", user.username,  operationItemType];
        entry.processDescription = [NSString stringWithFormat:@"dummy action %d", i];
        entry.processStatusText = [self dummyDescription];
        
        if (i % 2 == 0) {
            entry.processStatus = ProcessStatusWaiting;
        } else {
            entry.processStatus = ProcessStatusRunning;
        }
        
        [result addObject:entry];
    }
    return result;
}


- (NSMutableArray *)dummyEntriesWithOperationItem:(OperationItem *)operationItem {
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    for (int i = 0; i < 5; i++) {
        OperationItemActionLogEntry *entry = [[OperationItemActionLogEntry alloc] init];
        entry.processItemTitle = operationItem.title;
        entry.processDescription = [NSString stringWithFormat:@"audit library %d", i];
        entry.processStatusText = [self dummyDescription];
        
        if (i % 2 == 0) {
            entry.processStatus = ProcessStatusWaiting;
        } else {
            entry.processStatus = ProcessStatusRunning;
        }
        
        [result addObject:entry];
    }
    return result;
}

@end
