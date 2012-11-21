//
//  Server.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUOperateModel.h"

typedef enum {
    ServerRoleLibraryManager = 1,
    ServerRoleLibraryClient = 2,
    ServerRoleConfigurationManager = 3,
    ServerRoleEventServer = 4
}ServerRole;

typedef enum {
    ServerStatusError = 0,
    ServerStatusOK = 1,
    ServerStatusWarning = 2
}ServerStatus;

@interface Server : NSObject <BaseUOperateModel, NSCopying>

@property (nonatomic, copy) NSString *serverName;
@property (nonatomic, copy) NSString *hostName;
@property (nonatomic, copy) NSArray *roles;
@property (nonatomic) ServerStatus status;
@property (nonatomic, copy) NSString *version;
@property (nonatomic, copy) NSString *title;

- (id)initWithServerName:(NSString *)serverName;

+ (NSString *)serverRoleToString:(ServerRole)serverRole;

@end