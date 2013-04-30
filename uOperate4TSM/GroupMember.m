//
//  GroupMember.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "GroupMember.h"

@implementation GroupMember

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeGroupMember;
}

- (NSString *)title {
    return self.memberName;
}

- (OperationItemType)operationItemType {
    return [GroupMember operationItemTypeForClass];
}


@end
