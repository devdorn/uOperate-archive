//
//  StoragePoolSpaceTrigger.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 07.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "StoragePoolSpaceTrigger.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"

@implementation StoragePoolSpaceTrigger

- (NSString *)title {
    return self.storagePoolName;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems withStoragePool:(StoragePool *)storagePool andVersion:(NSString *)version {
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:StoragePoolSpaceTrigger.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}


+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeStoragePoolSpaceTrigger;
}

@end
