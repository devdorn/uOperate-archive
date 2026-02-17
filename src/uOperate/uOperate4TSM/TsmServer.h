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
    TsmServerRoleLibraryManager = 1,
    TsmServerRoleLibraryClient = 2,
    TsmServerRoleConfigurationManager = 3,
    TsmServerRoleEventServer = 4
}TsmServerRole;

typedef enum {
    TsmServerStatusError = 0,
    TsmServerStatusOK = 1,
    TsmServerStatusWarning = 2
}TsmServerStatus;

@interface TsmServer : BaseUOperateModel <NSCopying>
@property (nonatomic, strong) id serverId;
@property (nonatomic, copy) NSString *serverName;
@property (nonatomic, copy) NSString *hostName;
@property (nonatomic, copy) NSArray *roles;
@property (nonatomic) TsmServerStatus status;
@property (nonatomic, copy) NSString *version;

- (id)initWithServerId:(NSString *)serverId;

+ (NSString *)serverRoleToString:(TsmServerRole)serverRole;

@end