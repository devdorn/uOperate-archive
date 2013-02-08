//
//  ObjectMappings.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ObjectMappings.h"
#import "ActionCommand.h"
#import "RequestResultStatus.h"
#import "TsmServer.h"
#import "TsmServers.h"
#import "OperationItemRefreshPostRequest.h"
#import "Capability.h"
#import "OperationItemActionLogEntry.h"
#import "ActionCommand.h"
#import "AdminSchedule.h"
#import "ArCopyGroup.h"
#import "Association.h"
#import "BackupRestoreNode.h"
#import "ClientNode.h"
#import "ClientOptionSet.h"
#import "ClientSchedule.h"
#import "CollocationGroup.h"
#import "ConnectedServer.h"
#import "DatabaseLog.h"
#import "Datamover.h"
#import "Drive.h"
#import "Library.h"
#import "LibraryVolume.h"
#import "ManagementClass.h"
#import "Path.h"
#import "PolicySet.h"
#import "TsmProcess.h"
#import "ServerScript.h"
#import "StoragePool.h"
#import "StoragePoolVolume.h"
#import "TsmAdministrator.h"
#import "TsmSession.h"


@implementation ObjectMappings
+ (RKObjectMapping *)RKObjectMapping{ return nil; }
@end

#pragma mark - ResultStatusMappings

@implementation ResultStatusMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[RequestResultStatus class]];
    [mapping mapAttributes:@"code", @"message", @"maxRecordCount", nil];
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


#pragma mark - OperationItemRefreshPostRequestMappings

@implementation OperationItemRefreshPostRequestMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[OperationItemRefreshPostRequest class]];
    [mapping mapAttributes:@"itemId", @"operationItemType", nil];
    return mapping;
}

@end

#pragma mark - OperationItemRefreshPostRequestWrapperMappings

@implementation OperationItemRefreshPostRequestWrapperMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[OperationItemRefreshPostRequestWrapper class]];
    [mapping mapKeyPath:@"operationItems" toRelationship:@"operationItems" withMapping:OperationItemRefreshPostRequestMappings.RKObjectMapping];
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


#pragma mark - BaseTsmScheduleMappings

@implementation BaseTsmScheduleMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[BaseTsmSchedule class]];
	[mapping mapAttributes:@"lastUpdate", @"lastUpdateBy", @"dayOfMonth", @"dayOfWeek", @"duration", @"durationUnits", @"expiration", @"runningProcesses", @"itemId", @"month", @"operationItemType", @"period", @"periodUnits", @"priority", @"profile", @"scheduleName", @"scheduleStyle", @"startDate", @"startTime", @"weekOfMonth", nil];
    
    [mapping mapKeyPath:@"description" toAttribute:@"baseTsmScheduleDescription"];
    
	return mapping;
}
@end

#pragma mark - AdminScheduleMappings

@implementation AdminScheduleMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[AdminSchedule class]];
	[mapping mapAttributes:@"lastUpdate", @"lastUpdateBy", @"command", @"dayOfMonth", @"dayOfWeek", @"duration", @"durationUnits", @"expiration", @"runningProcesses", @"active", @"itemId", @"month", @"operationItemType", @"period", @"periodUnits", @"priority", @"profile", @"scheduleName", @"scheduleStyle", @"startDate", @"startTime", @"weekOfMonth", nil];

    [mapping mapKeyPath:@"description" toAttribute:@"adminScheduleDescription"];
    
	return mapping;
}
@end

#pragma mark - ArCopyGroupMappings

@implementation ArCopyGroupMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ArCopyGroup class]];
	[mapping mapAttributes:@"className", @"copyGroupName", @"destination", @"domainName", @"runningProcesses", @"itemId", @"lastUpdate", @"lastUpdateBy", @"operationItemType", @"profile", @"retainMinimumDays", @"retainVersion", @"retentionInitiation", @"serialization", @"setName", nil];
	return mapping;
}
@end

#pragma mark - AssociationMappings

@implementation AssociationMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Association class]];
	[mapping mapAttributes:@"domainName", @"runningProcesses", @"itemId", @"lastUpdate", @"lastUpdateBy", @"nodeName", @"operationItemType", @"scheduleName", nil];
	return mapping;
}
@end

#pragma mark - BackupRestoreNodeMappings

@implementation BackupRestoreNodeMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[BackupRestoreNode class]];
	[mapping mapAttributes:@"backupDate", @"className", @"deactivateDate", @"filespaceId", @"filespaceName", @"fileState", @"runningProcesses", @"hLName", @"itemId", @"lLName", @"nodeName", @"objectId", @"objectType", @"operationItemType", @"owner", nil];
	return mapping;
}
@end

#pragma mark - ConnectedComputerMappings

@implementation ConnectedComputerMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ConnectedComputer class]];
	[mapping mapAttributes:@"archiveDeleteAllowed", @"bytesReceivedLastSession", @"bytesSendLastSession", @"communicationMethodLastSession", @"communicationWaitLastSession", @"compression", @"durationOfLastSession", @"runningProcesses", @"hLAddress", @"idleWaitLastSession", @"invalidSignOnCount", @"itemId", @"lastAccessDate", @"lLAddress", @"locked", @"mediaWaitLastSession", @"nodeName", @"operationItemType", @"passwordSetDate", @"registeringAdmin", @"registrationDate", @"url", nil];
	return mapping;
}
@end

#pragma mark - ClientNodeMappings

@implementation ClientNodeMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ClientNode class]];
	[mapping mapAttributes:@"aggregation", @"archiveDeleteAllowed", @"autoFilespaceRename", @"backupDeleteAllowed", @"bytesReceivedLastSession", @"bytesSendLastSession", @"clientLevel", @"clientOSLevel", @"clientRelease", @"clientSubLevel", @"clientVersion", @"collocationGroupName", @"communicationMethodLastSession", @"communicationWaitLastSession", @"compression", @"contact", @"dataReadPath", @"dataWritePath", @"domainName", @"durationOfLastSession", @"emailAddress", @"guid", @"runningProcesses", @"hLAddress", @"idleWaitLastSession", @"invalidSignOnCount", @"itemId", @"keepMountPoint", @"lastAccessDate", @"lLAddress", @"locked", @"maximumMountPointsAllowed", @"mediaWaitLastSession", @"nodeName", @"nodeType", @"operationItemType", @"optionSet", @"passwordExpirationPeriod", @"passwordSetDate", @"platformName", @"proxyNodeAgent", @"proxyNodeTarget", @"registeringAdmin", @"registrationDate", @"sessionInitiation", @"tcpAddress", @"tcpName", @"transactionGroupMax", @"url", @"validateProtocol", nil];
	return mapping;
}
@end

#pragma mark - ClientOptionSetMappings

@implementation ClientOptionSetMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ClientOptionSet class]];
	[mapping mapAttributes:@"force", @"runningProcesses", @"itemId", @"obsolete", @"operationItemType", @"optionName", @"optionSetName", @"optionValue", @"sequenceNumber", @"whenObsolete", nil];
	return mapping;
}
@end

#pragma mark - ClientScheduleMappings

@implementation ClientScheduleMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ClientSchedule class]];
	[mapping mapAttributes:@"actions", @"lastUpdate", @"lastUpdateBy", @"dayOfMonth", @"dayOfWeek", @"domainName", @"duration", @"durationUnits", @"expiration", @"runningProcesses", @"itemId", @"month", @"objects", @"operationItemType", @"options", @"period", @"periodUnits", @"priority", @"profile", @"scheduleName", @"scheduleStyle", @"startDate", @"startTime", @"weekOfMonth", nil];

    [mapping mapKeyPath:@"description" toAttribute:@"baseTsmScheduleDescription"];
	
    return mapping;
}
@end

#pragma mark - CollocationGroupMappings

@implementation CollocationGroupMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[CollocationGroup class]];
	[mapping mapAttributes:@"collocationGroupName", @"runningProcesses", @"itemId", @"lastUpdate", @"lastUpdateBy", @"nodeName", @"operationItemType", nil];
    
    [mapping mapKeyPath:@"description" toAttribute:@"collocationGroupDescription"];
    
	return mapping;
}
@end

#pragma mark - ConnectedServerMappings

@implementation ConnectedServerMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ConnectedServer class]];
	[mapping mapAttributes:@"allowReplacement", @"archiveDeleteAllowed", @"bytesReceivedLastSession", @"bytesSendLastSession", @"communicationMethodLastSession", @"communicationWaitLastSession", @"compression", @"durationOfLastSession", @"graceDeletionPeriod", @"runningProcesses", @"hLAddress", @"idleWaitLastSession", @"invalidSignOnCount", @"itemId", @"lastAccessDate", @"lLAddress", @"locked", @"mediaWaitLastSession", @"nodeName", @"operationItemType", @"passwordSetDate", @"profile", @"registeringAdmin", @"registrationDate", @"serverName", @"serverPasswordSet", @"url", @"validateProtocol", @"virtualVolumeInvalidSignOnCount", @"virtualVolumePasswordSet", @"virtualVolumePasswordSetDate", nil];
    
    [mapping mapKeyPath:@"description" toAttribute:@"connectedServerDescription"];
    
	return mapping;
}
@end

#pragma mark - DatabaseLogMappings

@implementation DatabaseLogMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[DatabaseLog class]];
	[mapping mapAttributes:@"assignedCapacity", @"availableSpace", @"consumptionResetDate", @"cumulativeConsumtion", @"runningProcesses", @"itemId", @"logPoolPages", @"logPoolPctUtil", @"logPoolPctWait", @"maximumExtension", @"maximumReduction", @"maxPctUtil", @"operationItemType", @"pageSize", @"pctUtil", @"physicalVolumes", @"totalUsablePages", @"usedPages", nil];
	return mapping;
}
@end

#pragma mark - DatamoverMappings

@implementation DatamoverMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Datamover class]];
	[mapping mapAttributes:@"dataFormat", @"runningProcesses", @"hLAddress", @"itemId", @"lastUpdate", @"lastUpdateBy", @"lLAddress", @"moverName", @"moverType", @"online", @"operationItemType", @"userName", @"password", nil];
	return mapping;
}
@end

#pragma mark - DriveMappings

@implementation DriveMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Drive class]];
	[mapping mapAttributes:@"acsDriveId", @"allocatedTo", @"cleaningFrequency", @"deviceType", @"driveName", @"driveSerial", @"driveState", @"elementId", @"runningProcesses", @"online", @"itemId", @"lastUpdate", @"lastUpdateBy", @"libraryName", @"operationItemType", @"readFormats", @"volumeName", @"writeFormats", nil];
	return mapping;
}
@end

#pragma mark - LibraryMappings

@implementation LibraryMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Library class]];
	[mapping mapAttributes:@"acsId", @"autolabel", @"externalMgr", @"runningProcesses", @"itemId", @"lanFree", @"lastUpdate", @"lastUpdateBy", @"libraryName", @"librarySerial", @"libraryType", @"obeyMountRetention", @"operationItemType", @"primaryLibMgr", @"privateCategory", @"relabelScratch", @"resetDrives", @"scratchCategory", @"shared", @"wormScratchCat", nil];
    // we always get "camelCase" from service!
    [mapping mapKeyPath:@"wwnNumber" toAttribute:@"WWNNumber"];
	return mapping;
}
@end

#pragma mark - LibraryVolumeMappings

@implementation LibraryVolumeMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[LibraryVolume class]];
	[mapping mapAttributes:@"cleaningsLeft", @"devType", @"runningProcesses", @"homeElement", @"itemId", @"lastUse", @"libraryName", @"mediaType", @"operationItemType", @"owner", @"status", @"volumeName", nil];
	return mapping;
}
@end

#pragma mark - ManagementClassMappings

@implementation ManagementClassMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ManagementClass class]];
	[mapping mapAttributes:@"autoMigrateOnNonUse", @"className", @"defaultManagementClass", @"domainName", @"runningProcesses", @"itemId", @"lastUpdate", @"lastUpdateBy", @"migrationDestination", @"migrationRequiresBackup", @"operationItemType", @"profile", @"setName", @"spaceManagementTechnique", nil];
    
    [mapping mapKeyPath:@"description" toAttribute:@"managementClassDescription"];
    
	return mapping;
}
@end

#pragma mark - PathMappings

@implementation PathMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Path class]];
	[mapping mapAttributes:@"destinationName", @"destionationType", @"device", @"directory", @"externalManager", @"runningProcesses", @"initiatorId", @"itemId", @"lastUpdate", @"lastUpdateBy", @"libraryName", @"lun", @"nodeName", @"online", @"operationItemType", @"sourceName", @"sourceType" @"autoDetect", nil];
	return mapping;
}
@end

#pragma mark - PolicySetMappings

@implementation PolicySetMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[PolicySet class]];
	[mapping mapAttributes:@"defaultManagementClass", @"domainName", @"runningProcesses", @"itemId", @"lastUpdate", @"lastUpdateBy", @"operationItemType", @"profile", @"setName", nil];
    
    [mapping mapKeyPath:@"description" toAttribute:@"policySetDescription"];
    
	return mapping;
}
@end

#pragma mark - TsmProcessMappings

@implementation TsmProcessMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[TsmProcess class]];
	[mapping mapAttributes:@"bytesProcessed", @"filesProcessed", @"runningProcesses", @"itemId", @"operationItemType", @"processNumber", @"startDate", @"status", nil];
    
    [mapping mapKeyPath:@"description" toAttribute:@"tsmProcessDescription"];
    
	return mapping;
}
@end

#pragma mark - ServerScriptMappings

@implementation ServerScriptMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ServerScript class]];
	[mapping mapAttributes:@"command", @"runningProcesses", @"itemId", @"lastUpdate", @"lastUpdateBy", @"lineNumber", @"operationItemType", @"scriptName", nil];
	return mapping;
}
@end

#pragma mark - StoragePoolMappings

@implementation StoragePoolMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[StoragePool class]];
	[mapping mapAttributes:@"access", @"activeDataPools", @"amountMigrated", @"cache", @"collocate", @"continueCopyOnError", @"copyStoragePools", @"cRCData", @"delayPeriodForVolumeReuse", @"deviceClassName", @"elapsedMigrationTime", @"estimatedCapacity", @"runningProcesses", @"highMigPct", @"itemId", @"lastUpdate", @"lastUpdateBy", @"lowMigPct", @"maximumScratchVolumesAllowed", @"maximumSizeThreshold", @"migrationContinue", @"migrationDelay", @"migrationInProgess", @"migrationProcesses", @"nextStoragePool", @"numberOfScratchColumesUsed", @"offsiteReclamationLimit", @"operationItemType", @"overflowLocation", @"pctLogical", @"pctMigr", @"pctUtil", @"reclaimStoragePool", @"reclamationInProgress", @"reclamationProcesses", @"reclamationThreshold", @"reclamationType", @"shredCount", @"spaceTriggerUtil", @"storagePoolDataFormat", @"storagePoolName", @"storagePoolType", @"deviceClassAccessStrategie", @"autoCopy", @"deDuplicateData", @"identifyProcess", nil];

    [mapping mapKeyPath:@"description" toAttribute:@"storagePoolDescription"];
	
    return mapping;
}
@end

#pragma mark - StoragePoolVolumeMappings

@implementation StoragePoolVolumeMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[StoragePoolVolume class]];
	[mapping mapAttributes:@"access", @"beginReclaimPeriod", @"dateBecamePending", @"dateLastRead", @"dateLastWritten", @"deviceClassName", @"driveEncryptionKeyManager", @"endReclaimPeriod", @"estimatedCapacity", @"runningProcesses", @"inErrorState", @"itemId", @"lastUpdate", @"lastUpdateBy", @"mvsLanfreeCapable", @"numberOfReadErrors", @"numberOfTimesMounted", @"numberOfWritableSides", @"numberOfWriteErrors", @"operationItemType", @"pctReclaimableSpace", @"pctUtil", @"scaledCapacityApplied", @"scratchVolume", @"storagePoolName", @"volumeLocation", @"volumeName", @"volumeStatus", @"writePassNumber", nil];
	return mapping;
}
@end

#pragma mark - TsmAdministratorMappings

@implementation TsmAdministratorMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[TsmAdministrator class]];
	[mapping mapAttributes:@"administratorName", @"analystPrivilege", @"clientAccessPrivilege", @"clientOwnerPrivilege", @"contact", @"emailAddress", @"runningProcesses", @"invalidSignOnCount", @"itemId", @"lastAccessDate", @"locked", @"operationItemType", @"operatorPrivilege", @"passwordExpirationPeriod", @"passwordSetDate", @"policyPrivilege", @"profile", @"registeringAdmin", @"registrationDate", @"storagePrivilege", @"systemPrivilege", nil];
	return mapping;
}
@end

#pragma mark - TsmSessionMappings

@implementation TsmSessionMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[TsmSession class]];
	[mapping mapAttributes:@"bytesReceived", @"bytesSent", @"clientName", @"clientPlatform", @"communicationMethod", @"runningProcesses", @"inputMountWait", @"inputVolAccess", @"inputVolWait", @"itemId", @"lastVerb", @"mountPointWait", @"operationItemType", @"outputMountWait", @"outputVolAccess", @"outputVolWait", @"ownerName", @"sessionId", @"sessionState", @"sessionType", @"startDate", @"verbState", @"waitTime", nil];
	return mapping;
}
@end