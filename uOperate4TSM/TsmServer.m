//
//  Server.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "TsmServer.h"
#import "SoftwareVersionRange.h"

@implementation TsmServer

- (id)initWithServerId:(NSString *)serverId {
    self = [super init];
    if (self) {
        self.serverId = serverId;
    }
    return self;
}

-(void)setServerName:(NSString *)serverName {
    _serverName = serverName;
    self.title = serverName;
}

+ (NSString *)serverRoleToString:(TsmServerRole)serverRole {
    NSString *result = nil;
    
    switch(serverRole) {
        case TsmServerRoleConfigurationManager:
            result = @"CM"; // @"Configuration Manager";
            break;
        case TsmServerRoleLibraryClient:
            result = @"LC"; // @"Library Client";
            break;
        case TsmServerRoleEventServer:
            result = @"ES"; //@"Event Server";
            break;
        case TsmServerRoleLibraryManager:
            result = @"LM"; //@"Library Manager";
            break;
        default:
            [NSException raise:NSGenericException format:@"Unexpected ServerRole."];
    }
    
    return result;
}


- (void)setVersion:(NSString *)version {
    _version = [SoftwareVersionRange adjustVersionString:version];
}

#pragma mark NSCopying protocoll
- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    
    if (copy) {
        // Set primitives
//        [copy setServerName:self.serverName];
        [copy setHostName:self.hostName];
        [copy setRoles:[[NSMutableArray alloc] initWithArray:self.roles copyItems:YES]];
        [copy setStatus:self.status];
        [copy setVersion:self.version];
        [copy setTitle:self.title];
        [copy setServerId:self.serverId];
    }
    return copy;
}

#pragma mark -

- (BOOL)isEqual:(id)object {
    if (![object isKindOfClass:[TsmServer class]]) {
        return NO;
    }
    
    TsmServer *server = object;
    
    BOOL result = [self.serverId isEqualToString:server.serverId];
    return result;
}

@end