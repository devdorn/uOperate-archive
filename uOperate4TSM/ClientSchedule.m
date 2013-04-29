//
//  ClientSchedule.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ClientSchedule.h"

@implementation ClientSchedule

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeClientSchedule;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:ClientSchedule.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

- (OperationItemType)operationItemType {
    return [ClientSchedule operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[super labelValueListFromObject] mutableCopy];
    
    [result insertObject:[[KeyLabelValue alloc]initWithLabel:@"Policy Domain Name" andValue:self.domainName] atIndex:0];
    [result insertObject:[[KeyLabelValue alloc]initWithLabel:@"Action" andValue:self.action] atIndex:3];
    [result insertObject:[[KeyLabelValue alloc]initWithLabel:@"Options" andValue:self.options] atIndex:4];
    [result insertObject:[[KeyLabelValue alloc]initWithLabel:@"Objects" andValue:self.objects] atIndex:5];
    
    return result;
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    if (operationItemAction.identifier != 60101) { // define
        return self.scheduleName;
    }
    
    return nil;
}

@end
