//
//  Domain.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "Domain.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"

@implementation Domain

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeDomain;
}

+ (NSArray *)entitySortColumnTitles {
    return [[NSMutableArray alloc] init];
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:Domain.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

- (NSString *)title {
    return self.domainName;
}


- (OperationItemType)operationItemType {
    return [Domain operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    return result;
}
@end
