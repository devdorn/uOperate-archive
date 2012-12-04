//
//  ObjectMappings.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ObjectMappings.h"
#import "RequestResultStatus.h"
#import "TsmServer.h"
#import "TsmServers.h"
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
    
    //    [mapping mapKeyPath:@"message" toAttribute:@"message"];
    return mapping;
}

@end

#pragma mark - TsmServerMappings

@implementation TsmServerMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[TsmServer class]];
    [mapping mapAttributes:@"itemId", @"serverName", @"hostName", @"roles", @"status", @"version", nil];
    
    return mapping;
}

@end

#pragma mark - TsmServersMappings

@implementation TsmServersMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[TsmServers class]];
    [mapping mapKeyPath:@"tsmservers" toRelationship:@"list" withMapping:TsmServerMappings.RKObjectMapping];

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
    [mapping mapAttributes:@"itemId", @"operationItemType", nil];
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
    [mapping mapAttributes:@"itemId", @"libraryName", @"libraryType", @"acsId", @"privateCategory", @"scratchCategory", @"wormscratchCat", @"externalMgr", @"shared", @"lanFree", @"obeyMountRetention", @"primaryLibMgr",  @"librarySerial", @"autolabel", @"relabelScratch", @"resetDrives", @"lastUpdateBy", @"lastUpdate", @"runningProcesses", nil];
    // we always get "camelCase" from service!
    [mapping mapKeyPath:@"wwnNumber" toAttribute:@"WWNNumber"];
    return mapping;
}

@end

#pragma mark - LibraryVolumeMappings

@implementation LibraryVolumeMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[LibraryVolume class]];
    [mapping mapAttributes:@"itemId", @"libraryName", @"volumeName", @"status", @"owner", @"lastUse", @"homeElement", @"cleaningsLeft", @"devType",@"mediaType", @"runningProcesses", nil];
    return mapping;
}

@end

#pragma mark - DriveMappings

@implementation DriveMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Drive class]];
    [mapping mapAttributes:
     @"itemId", @"libraryName", @"driveName", @"deviceType", @"online", @"readFormats", @"writeFormats", @"elementId", @"acsDriveId", @"driveSerial", @"driveState", @"allocatedTo", @"lastUpdateBy", @"lastUpdate", @"cleaningFrequency", @"volumeName", @"runningProcesses", nil];
    return mapping;
}
@end

