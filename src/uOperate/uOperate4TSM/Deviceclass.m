//
//  Deviceclass.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "Deviceclass.h"

@implementation Deviceclass


+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeDeviceclass;
}

- (NSString *)title {
    return self.deviceClassName;
}

- (OperationItemType)operationItemType {
    return [Deviceclass operationItemTypeForClass];
}


@end
