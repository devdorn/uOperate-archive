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
@synthesize serverName = _serverName;
@synthesize hostName = _hostName;
@synthesize roles = _roles;
@synthesize status  = _status;
@synthesize version = _version;

+ (NSString *)serverRoleToString:(ServerRole)serverRole {
    NSString *result = nil;
    
    switch(serverRole) {
        case ServerRoleConfigurationManager:
            result = @"CM"; // @"Configuration Manager";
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

//- (BOOL)isEqual:(id)object {
//    if (![object isKindOfClass:[Server class]]) {
//        return NO;
//    }
//    return [[self serverName] isEqual:[object serverName]];
//}


@end
