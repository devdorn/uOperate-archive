//
//  ServerScriptCommand.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ServerScriptCommand.h"

@implementation ServerScriptCommand

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeServerScriptCommand;
}

- (NSString *)title {
    return self.scriptName;
}

- (OperationItemType)operationItemType {
    return [ServerScriptCommand operationItemTypeForClass];
}

@end
