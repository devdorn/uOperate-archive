//
//  GroupMemberName.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "GroupMemberName.h"

@implementation GroupMemberName

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeGroupMemberName;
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
    return [GroupMemberName operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    
    return result;
}

@end
