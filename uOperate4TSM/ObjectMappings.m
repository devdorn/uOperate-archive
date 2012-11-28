//
//  ObjectMappings.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ObjectMappings.h"
#import "RequestResultStatus.h"
#import "Server.h"
#import "Servers.h"
#import "Capability.h"
#import "OperationItemActionLogEntry.h"
#import "Library.h"
#import "LibraryVolume.h"
#import "Drive.h"
#import "ActionCommand.h"

@implementation ObjectMappings
+ (RKObjectMapping *)RKObjectMapping{ return nil; }
@end

#pragma mark - ResultStatusMappings

@implementation ResultStatusMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[RequestResultStatus class]];
    [mapping mapAttributes:@"code", @"message", nil];
    
    //    [mapping mapKeyPath:@"code" toAttribute:@"code"];
    //    [mapping mapKeyPath:@"message" toAttribute:@"message"];
    return mapping;
}

@end

#pragma mark - ServerMappings

@implementation ServerMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Server class]];
    [mapping mapAttributes:@"serverName", @"hostName", @"roles", @"status", @"version", nil];
    return mapping;
}

@end

#pragma mark - ServersMappings

@implementation ServersMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Servers class]];
    [mapping mapKeyPath:@"servers" toRelationship:@"list" withMapping:ServerMappings.RKObjectMapping];

    return mapping;
}

@end

#pragma mark - ActionCommandMappings
@implementation ActionCommandMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ActionCommand class]];
    [mapping mapKeyPath:@"serverId" toAttribute:@"serverId"];
    [mapping mapKeyPath:@"command" toAttribute:@"commandString"];
    return mapping;
}

@end


#pragma mark - CapabilityMappings

@implementation CapabilityMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Capability class]];
    [mapping mapKeyPath:@"id" toAttribute:@"identifier"];
    return mapping;
}

@end

#pragma mark - CapabilityPostRequestMappings

@implementation CapabilityPostRequestMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[CapabilityPostRequest class]];
    [mapping mapAttributes:@"title", @"operationItemType", nil];
    return mapping;
}

@end

#pragma mark - CapabilityPostRequestWrapperMappings

@implementation CapabilityPostRequestWrapperMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[CapabilityPostRequestWrapper class]];
    [mapping mapKeyPath:@"operationItems" toRelationship:@"list" withMapping:CapabilityPostRequestMappings.RKObjectMapping];
    return mapping;
}
@end


#pragma mark - OperationItemActionLogEntryMappings

@implementation OperationItemActionLogEntryMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[OperationItemActionLogEntry class]];
    [mapping mapAttributes:@"processItemTitle", @"processDescription", @"processStatusText", @"processStatus", @"processId", @"requestId", nil];
    return mapping;
}

@end

#pragma mark - LibraryMappings

@implementation LibraryMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Library class]];
    [mapping mapAttributes:@"libraryName", @"libraryType", @"acsId", @"privateCategory", @"scratchCategory", @"wormscratchCat", @"externalMgr", @"shared", @"lanFree", @"obeyMountRetention", @"primaryLibMgr",  @"librarySerial", @"autolabel", @"relabelScratch", @"resetDrives", @"lastUpdateBy", @"lastUpdate", @"runningProcesses", nil];
    // we always get camelCase from service!
    [mapping mapKeyPath:@"wWNNumber" toAttribute:@"WWNNumber"];
    return mapping;
}

@end

#pragma mark - LibraryVolumeMappings

@implementation LibraryVolumeMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[LibraryVolume class]];
    [mapping mapAttributes:@"libraryName", @"volumeName", @"status", @"owner", @"lastUse", @"homeElement", @"cleaningsLeft", @"devType",@"mediaType", @"runningProcesses", nil];
    return mapping;
}

@end

#pragma mark - DriveMappings

@implementation DriveMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Drive class]];
    [mapping mapAttributes:
     @"libraryName", @"driveName", @"deviceType", @"online", @"readFormats", @"writeFormats", @"elementId", @"acsDriveId", @"driveSerial", @"driveState", @"allocatedTo", @"lastUpdateBy", @"lastUpdate", @"cleaningFrequency", @"volumeName", @"runningProcesses", nil];
    return mapping;
}

@end

