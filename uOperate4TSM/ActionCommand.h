//
//  ActionCommand.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 27.11.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface ActionCommand : NSObject

@property (nonatomic, copy) NSString *serverId;
@property (nonatomic, copy) NSString *commandString;
@property (nonatomic, copy) NSString *resultString;

- (id)initWithServerId:(NSString *)serverId andCommandString:(NSString *)commandString;

@end
