//
//  ManagementClass.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ManagementClass.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"

@implementation ManagementClass

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeManagementClass;
}

+ (NSArray *)entitySortColumnTitles {
    return [[NSMutableArray alloc] init];
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:ManagementClass.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

- (NSString *)title {
    return self.className;
}

- (OperationItemType)operationItemType {
    return [ManagementClass operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    return result;
}

@end
