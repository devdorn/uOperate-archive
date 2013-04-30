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

- (NSString *)title {
    return self.name;
}

- (OperationItemType)operationItemType {
    return [GroupMemberName operationItemTypeForClass];
}

@end
