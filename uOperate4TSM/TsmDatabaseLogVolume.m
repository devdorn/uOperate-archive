//
//  TsmDatabaseLogVolume.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "TsmDatabaseLogVolume.h"

@implementation TsmDatabaseLogVolume

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeTsmDatabaseLogVolume;
}


- (NSString *)title {
    return self.cpy1Name;
}

- (OperationItemType)operationItemType {
    return [TsmDatabaseLogVolume operationItemTypeForClass];
}

@end
