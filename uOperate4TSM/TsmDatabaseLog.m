//
//  DatabaseLog.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "TsmDatabaseLog.h"

@implementation TsmDatabaseLog

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeTsmDatabaseLog;
}

- (NSString *)title {
    return @"Database Log";
}

- (OperationItemType)operationItemType {
    return [TsmDatabaseLog operationItemTypeForClass];
}

@end
