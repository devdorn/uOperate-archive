//
//  Server.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Server.h"
#import "SoftwareVersionRange.h"

@implementation Server

- (id)initWithServerName:(NSString *)serverName{
    self = [super init];
    if (self) {
        self.serverName = serverName;
    }
    return self;
}

-(void)setServerName:(NSString *)serverName {
    _serverName = serverName;
    self.title = serverName;
}

+ (NSString *)serverRoleToString:(ServerRole)serverRole {
    NSString *result = nil;
    
    switch(serverRole) {
        case ServerRoleConfigurationManager:
            result = @"CM"; // @"Configuration Manager";
            break;
        case ServerRoleLibraryClient:
            result = @"LC"; // @"Library Client";
            break;
        case ServerRoleEventServer:
            result = @"ES"; //@"Event Server";
            break;
        case ServerRoleLibraryManager:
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
        [copy setServerName:self.serverName];
        [copy setHostName:self.hostName];
        [copy setRoles:[[NSMutableArray alloc] initWithArray:self.roles copyItems:YES]];
        [copy setStatus:self.status];
        [copy setVersion:self.version];
        [copy setTitle:self.title];
        [copy setItemId:self.itemId];
    }
    return copy;
}

@end