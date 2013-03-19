//
//  ServerGroup.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ServerGroup.h"

@implementation ServerGroup

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeServerGroup;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    return nil;
}

- (NSString *)title {
    return self.name;
}

- (OperationItemType)operationItemType {
    return [ServerGroup operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    
    return result;
}

@end
