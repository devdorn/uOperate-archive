//
//  TsmDatabaseVolume.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "TsmDatabaseVolume.h"

@implementation TsmDatabaseVolume

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeTsmDatabaseVolume;
}

- (NSString *)title {
    return self.cpy1Name;
}

- (OperationItemType)operationItemType {
    return [TsmDatabaseVolume operationItemTypeForClass];
}

@end
