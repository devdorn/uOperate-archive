//
//  ServerScript.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItem.h"

@interface ServerScript : OperationItem

@property (nonatomic, copy) NSString *command;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic) NSInteger lineNumber;
@property (nonatomic, copy) NSString *scriptName;

@end
