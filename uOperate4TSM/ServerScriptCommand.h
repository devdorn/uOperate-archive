//
//  ServerScriptCommand.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@interface ServerScriptCommand : BaseOperationItem

@property (nonatomic, copy) NSString *scriptName;
@property (nonatomic) NSInteger lineNumber;
@property (nonatomic, copy) NSString *command;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;

@end
