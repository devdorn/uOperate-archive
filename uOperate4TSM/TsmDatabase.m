//
//  TsmDatabase.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "TsmDatabase.h"

@implementation TsmDatabase

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeTsmDatabase;
}

- (NSString *)title {
    return @"Database";
}

- (OperationItemType)operationItemType {
    return [TsmDatabase operationItemTypeForClass];
}



@end
