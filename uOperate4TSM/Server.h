//
//  Server.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

typedef enum{
    ServerRoleLibraryManager = 1,
    ServerRoleConfigurationManager = 2,
    ServerRoleEventServer = 3
}ServerRole;

typedef enum{
    ServerStatusError = 0,
    ServerStatusOnline = 1,
    ServerStatusOffline = 2
}ServerStatus;

@interface Server : NSObject

@property (nonatomic, strong) NSString *serverName;
@property (nonatomic, strong) NSString *hostName;
@property (nonatomic, strong) NSArray *roles;
@property (nonatomic) ServerStatus status;


+ (NSString *)serverRoleToString:(ServerRole)serverRole;

@end
