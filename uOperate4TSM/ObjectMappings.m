//
//  ObjectMappings.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ObjectMappings.h"

@implementation ObjectMappings
+ (RKObjectMapping *)RKObjectMapping{ return nil; }
@end

#pragma mark - ResultStatusMappings

@implementation ResultStatusMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[RequestResultStatus class]];
    [mapping mapAttributes:@"code", @"message", @"maxRecordCount", @"maxFilteredRecordCount", nil];
    return mapping;
}

@end

#pragma mark - TsmServerMappings

@implementation TsmServerMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[TsmServer class]];
    [mapping mapAttributes:@"serverId", @"serverName", @"hostName", @"roles", @"status", @"version", nil];
    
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
    [mapping mapAttributes:@"name", @"itemKeys", @"operationItemType", nil];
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
    [mapping mapKeyPath:@"result" toAttribute:@"resultString"];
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
    [mapping mapAttributes:@"itemKeys", @"operationItemType", nil];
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

#pragma mark - ServerActivityMappings

@implementation ServerActivityMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ServerActivity class]];
    [mapping mapAttributes:@"activityId", @"title", @"activityDescription", @"serverActivityType", @"startDate", nil];
    return mapping;
}

@end

#pragma mark - ServerActivityLogMessageMappings

@implementation ServerActivityLogMessageMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ServerActivityLogMessage class]];
    [mapping mapAttributes:@"messageId", @"startDate", @"message", @"severity", nil];
    return mapping;
}

@end

#pragma mark - AdminScheduleMappings

@implementation AdminScheduleMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[AdminSchedule class]];
	[mapping mapAttributes:@"lastUpdate", @"lastUpdateBy", @"command", @"dayOfMonth", @"dayOfWeek", @"duration", @"durationUnits", @"expiration",@"active", @"itemKeys", @"month", @"operationItemType", @"period", @"periodUnits", @"priority", @"profile", @"scheduleName", @"scheduleStyle", @"startDate", @"startTime", @"weekOfMonth", @"name", nil];

    [mapping mapKeyPath:@"description" toAttribute:@"scheduleDescription"];
    
	return mapping;
}
@end

#pragma mark - ArCopyGroupMappings

@implementation ArCopyGroupMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ArCopyGroup class]];
	[mapping mapAttributes:@"className", @"cpyGroupName", @"destination", @"domainName",@"itemKeys", @"lastUpdate", @"lastUpdateBy", @"operationItemType", @"profile", @"retainMinimumDays", @"retainVersion", @"retentionInitiation", @"serialization", @"setName", @"name", nil];
	return mapping;
}
@end

#pragma mark - AssociationMappings

@implementation AssociationMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Association class]];
	[mapping mapAttributes:@"domainName",@"itemKeys", @"lastUpdate", @"lastUpdateBy", @"nodeName", @"operationItemType", @"scheduleName", @"name", nil];
	return mapping;
}
@end

#pragma mark - BackupRestoreNodeMappings

@implementation BackupRestoreNodeMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[BackupRestoreNode class]];
	[mapping mapAttributes:@"backupDate", @"className", @"deactivateDate", @"filespaceId", @"filespaceName", @"fileState",@"hLName", @"itemKeys", @"lLName", @"nodeName", @"objectId", @"objectType", @"operationItemType", @"owner", @"name", nil];
	return mapping;
}
@end


#pragma mark - BuCopyGroupMappings

@implementation BuCopyGroupMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[BuCopyGroup class]];
	[mapping mapAttributes:@"className", @"cpyGroupName", @"cpyMode", @"destination", @"domainName", @"frequency", @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"name", @"operationItemType",  @"profile", @"retainExtraVersions", @"retainOnlyVersions", @"serialization", @"setName", @"tocDestination", @"versionsDataDeleted", @"versionsDataExist", nil];
	return mapping;
}
@end


#pragma mark - CopyGroupMappings

@implementation CopyGroupMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[CopyGroup class]];
	[mapping mapAttributes:@"className", @"cpyGroupName", @"cpyMode", @"destination", @"domainName", @"frequency", @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"name", @"operationItemType", @"profile", @"retainExtraVersions", @"retainMinimumDays", @"retainOnlyVersions", @"retainVersion", @"retentionInitiation", @"serialization", @"setName", @"tocDestination", @"versionsDataDeleted", @"versionsDataExist", nil];
	return mapping;
}
@end

#pragma mark - ConnectedComputerMappings

@implementation ConnectedComputerMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ConnectedComputer class]];
	[mapping mapAttributes:@"archiveDeleteAllowed", @"bytesReceivedLastSession", @"bytesSendLastSession",  @"communicationWaitLastSession", @"compression", @"durationOfLastSession",@"hLAddress", @"idleWaitLastSession", @"itemKeys", @"lastAccessDate", @"lLAddress", @"locked", @"mediaWaitLastSession", @"nodeName", @"operationItemType", @"registeringAdmin", @"registrationDate", @"url", @"name", nil];
	return mapping;
}
@end

#pragma mark - ClientNodeMappings

@implementation ClientNodeMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ClientNode class]];
	[mapping mapAttributes:@"aggregation", @"archiveDeleteAllowed", @"autoFilespaceRename", @"backupDeleteAllowed", @"bytesReceivedLastSession", @"bytesSendLastSession", @"clientLevel", @"clientOSLevel", @"clientRelease", @"clientSubLevel", @"clientVersion", @"collocationGroupName", @"communicationMethodLastSession", @"communicationWaitLastSession", @"compression", @"contact", @"dataReadPath", @"dataWritePath", @"domainName", @"durationOfLastSession", @"emailAddress", @"guid",@"hLAddress", @"idleWaitLastSession", @"invalidSignOnCount", @"itemKeys", @"keepMountPoint", @"lastAccessDate", @"lLAddress", @"locked", @"maximumMountPointsAllowed", @"mediaWaitLastSession", @"nodeName", @"nodeType", @"operationItemType", @"optionSet", @"passwordExpirationPeriod", @"passwordSetDate", @"platformName", @"proxyNodeAgent", @"proxyNodeTarget", @"registeringAdmin", @"registrationDate", @"sessionInitiation", @"tcpAddress", @"tcpName", @"transactionGroupMax", @"url", @"validateProtocol", @"name", nil];
	return mapping;
}
@end

#pragma mark - ClientOptionSetMappings

@implementation ClientOptionSetMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ClientOptionSet class]];
	[mapping mapAttributes:@"force",@"itemKeys", @"obsolete", @"operationItemType", @"optionName", @"optionSetName", @"optionValue", @"sequenceNumber", @"whenObsolete", @"name", nil];
	return mapping;
}
@end

#pragma mark - ClientScheduleMappings

@implementation ClientScheduleMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ClientSchedule class]];
	[mapping mapAttributes:@"action", @"lastUpdate", @"lastUpdateBy", @"dayOfMonth", @"dayOfWeek", @"domainName", @"duration", @"durationUnits", @"expiration",@"itemKeys", @"month", @"objects", @"operationItemType", @"options", @"period", @"periodUnits", @"priority", @"profile", @"scheduleName", @"scheduleStyle", @"startDate", @"startTime", @"weekOfMonth", @"name", nil];

    [mapping mapKeyPath:@"description" toAttribute:@"scheduleDescription"];
	
    return mapping;
}
@end

#pragma mark - CollocationGroupMappings

@implementation CollocationGroupMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[CollocationGroup class]];
	[mapping mapAttributes:@"collocationGroupName",@"itemKeys", @"lastUpdate", @"lastUpdateBy", @"nodeName", @"operationItemType", @"name", nil];
    
    [mapping mapKeyPath:@"description" toAttribute:@"collocationGroupDescription"];
    
	return mapping;
}
@end

#pragma mark - ConnectedServerMappings

@implementation ConnectedServerMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ConnectedServer class]];
	[mapping mapAttributes:@"allowReplacement", @"archiveDeleteAllowed", @"bytesReceivedLastSession", @"bytesSendLastSession", @"communicationWaitLastSession", @"compression", @"durationOfLastSession", @"graceDeletionPeriod",@"hLAddress", @"idleWaitLastSession",  @"itemKeys", @"lastAccessDate", @"lLAddress", @"locked", @"mediaWaitLastSession", @"nodeName", @"operationItemType", @"profile", @"registeringAdmin", @"registrationDate", @"serverName", @"serverPasswordSet", @"url", @"validateProtocol", @"virtualVolumeInvalidSignOnCount", @"virtualVolumePasswordSet", @"virtualVolumePasswordSetDate", @"name", nil];
    
    [mapping mapKeyPath:@"description" toAttribute:@"connectedServerDescription"];
    
	return mapping;
}
@end

#pragma mark - DeviceclassMappings

@implementation DeviceclassMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Deviceclass class]];
	[mapping mapAttributes:@"capcity", @"deviceClassAccessStrategie", @"deviceClassName", @"deviceType", @"directory", @"driveEncryption", @"format", @"hLAddress", @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"libraryName", @"minimumCapacity", @"mountLimit", @"mountRetention", @"mountWait", @"name", @"operationItemType", @"prefix", @"retryInterval", @"retryPeriod", @"scaledCapacity", @"serverName", @"shared", @"storagePoolCount", @"worm", nil];
	return mapping;
}
@end

#pragma mark - DatamoverMappings

@implementation DatamoverMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Datamover class]];
	[mapping mapAttributes:@"dataFormat",@"hLAddress", @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"lLAddress", @"moverName", @"moverType", @"online", @"operationItemType", @"userName", nil];
	return mapping;
}
@end

#pragma mark - DriveMappings

@implementation DriveMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Drive class]];
	[mapping mapAttributes:@"acsDriveId", @"allocatedTo", @"cleaningFrequency", @"deviceType", @"driveName", @"driveSerial", @"driveState",@"online", @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"libraryName", @"operationItemType", @"readFormats", @"volumeName", @"writeFormats", @"name", nil];
	return mapping;
}
@end

#pragma mark - DomainMappings

@implementation DomainMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Domain class]];
	[mapping mapAttributes:@"activateDate", @"activatedPolicySet", @"activeStgPools", @"archiveRetention", @"backupRetention", @"defaultMgmtClass", @"domainDescription", @"domainName", @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"name", @"numNodes", @"operationItemType", @"profile", nil];
	return mapping;
}
@end

#pragma mark - LibraryMappings

@implementation LibraryMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Library class]];
	[mapping mapAttributes:@"acsId", @"autolabel", @"externalMgr",@"itemKeys", @"lanFree", @"lastUpdate", @"lastUpdateBy", @"libraryName", @"librarySerial", @"libraryType", @"obeyMountRetention", @"operationItemType", @"primaryLibMgr", @"privateCategory", @"relabelScratch", @"resetDrives", @"scratchCategory", @"shared", @"wormScratchCat", @"name", nil];
	return mapping;
}
@end


#pragma mark - GroupMemberMappings

@implementation GroupMemberMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[GroupMember class]];
	[mapping mapAttributes:@"groupName", @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"memberName", @"name", @"operationItemType", nil];
	return mapping;
}
@end

#pragma mark - GroupMemberNameMappings

@implementation GroupMemberNameMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[GroupMemberName class]];
	[mapping mapAttributes:@"itemKeys", @"name", @"operationItemType", nil];
	return mapping;
}
@end

#pragma mark - LibraryVolumeMappings

@implementation LibraryVolumeMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[LibraryVolume class]];
	[mapping mapAttributes:@"cleaningsLeft", @"devType",@"homeElement", @"itemKeys", @"lastUse", @"libraryName", @"mediaType", @"operationItemType", @"owner", @"status", @"volumeName", @"name", nil];
	return mapping;
}
@end


#pragma mark - ManagementClassMappings

@implementation ManagementClassMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ManagementClass class]];
	[mapping mapAttributes:@"autoMigrateOnNonUse", @"className", @"defaultManagementClass", @"domainName", @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"managementClassDescription", @"migrationDestination", @"migrationRequiresBackup", @"name", @"operationItemType", @"profile", @"setName", @"spaceManagementTechnique", nil];
    
    [mapping mapKeyPath:@"cpyGroups" toRelationship:@"cpyGroups" withMapping:CopyGroupMappings.RKObjectMapping];
    
	return mapping;
}
@end


#pragma mark - PathMappings

@implementation PathMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Path class]];
	[mapping mapAttributes:@"destinationName", @"destionationType", @"device", @"directory", @"externalManager",@"initiatorId", @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"libraryName", @"lun", @"nodeName", @"online", @"operationItemType", @"sourceName", @"sourceType", @"name", nil];
	return mapping;
}
@end

#pragma mark - PolicySetMappings

@implementation PolicySetMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[PolicySet class]];
	[mapping mapAttributes:@"defaultManagementClass", @"domainName",@"itemKeys", @"lastUpdate", @"lastUpdateBy", @"operationItemType", @"profile", @"setName", @"name", nil];
    
    [mapping mapKeyPath:@"description" toAttribute:@"policySetDescription"];
    
	return mapping;
}
@end

#pragma mark - TsmDatabaseMappings

@implementation TsmDatabaseMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[TsmDatabase class]];
	[mapping mapAttributes:@"assignedCapacity", @"availableSpace", @"backupChangedMB", @"backupChangedPct", @"backupRunning", @"backupTriggerExists", @"backupType", @"bufferPoolPages", @"cacheHitPct", @"cacheWaitPct", @"dbReorgEst", @"dbReorgEstTime", @"deviceclass", @"expansionPercentage", @"expansionPrefix", @"fullPercentage", @"incrementalDeviceclass", @"itemKeys", @"lastBackupDate", @"logFullPct", @"maximumExtension", @"maximumReduction", @"maximumSize", @"maxPctUtil", @"minInterval", @"minLogFree", @"mirrorPrefix1", @"mirrorPrefix2", @"name", @"numberBackupIncrementals", @"numIncremental", @"operationItemType", @"pageSize", @"pctUtil", @"permPageLimit", @"physicalVolumes", @"spaceTriggerExists", @"totalBufferRequests", @"totalUsablePages", @"usedPages", @"usedPermPages", nil];
	return mapping;
}
@end

#pragma mark - TsmDatabaseLogMappings

@implementation TsmDatabaseLogMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[TsmDatabaseLog class]];
	[mapping mapAttributes:@"assignedCapacity", @"availableSpace", @"consumptionResetDate", @"cumulativeConsumtion", @"expansionPercentage", @"expansionPrefix", @"fullPercentage", @"itemKeys", @"logPoolPages", @"logPoolPctUtil", @"logPoolPctWait", @"maximumExtension", @"maximumReduction", @"maximumSize", @"maxPctUtil", @"mirrorPrefix1", @"mirrorPrefix2", @"name", @"operationItemType", @"pageSize", @"pctUtil", @"physicalVolumes", @"spaceTriggerExists", @"totalUsablePages", @"usedPages", nil];
	return mapping;
}
@end

#pragma mark - TsmDatabaseLogVolumeMappings

@implementation TsmDatabaseLogVolumeMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[TsmDatabaseLogVolume class]];
	[mapping mapAttributes:@"allocatedSpace", @"availableSpace", @"cpy1Name", @"cpy1Status", @"cpy2Name", @"cpy2Status", @"cpy3Name", @"cpy3Status", @"freeSpace", @"itemKeys", @"name", @"operationItemType", nil];
	return mapping;
}
@end

#pragma mark - TsmDatabaseVolumeMappings

@implementation TsmDatabaseVolumeMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[TsmDatabaseVolume class]];
	[mapping mapAttributes:@"allocatedSpace", @"availableSpace", @"cpy1Name", @"cpy1Status", @"cpy2Name", @"cpy2Status", @"cpy3Name", @"cpy3Status", @"freeSpace", @"itemKeys", @"name", @"operationItemType", nil];
	return mapping;
}
@end

#pragma mark - TsmProcessMappings

@implementation TsmProcessMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[TsmProcess class]];
	[mapping mapAttributes:@"bytesProcessed", @"filesProcessed",@"itemKeys", @"operationItemType", @"processNumber", @"startDate", @"status", @"name", nil];
    
    [mapping mapKeyPath:@"description" toAttribute:@"tsmProcessDescription"];
    
	return mapping;
}
@end

#pragma mark - ServerScriptMappings

@implementation ServerScriptMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ServerScript class]];
	[mapping mapAttributes:@"scriptName", @"scriptDescription", @"profile", @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"operationItemType", @"name", nil];
    [mapping mapKeyPath:@"serverScriptCommands" toRelationship:@"serverScriptCommands" withMapping:ServerScriptCommandMappings.RKObjectMapping];
	return mapping;
}
@end

#pragma mark - ServerScriptCommandMappings

@implementation ServerScriptCommandMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ServerScriptCommand class]];
	[mapping mapAttributes:@"scriptName", @"lineNumber", @"command", @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"operationItemType", @"name", nil];
    
	return mapping;
}
@end

#pragma mark - ServerOptionMappings

@implementation ServerOptionMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ServerOption class]];
	[mapping mapAttributes:@"itemKeys", @"optionName", @"optionValue", @"name", nil];
	return mapping;
}
@end

#pragma mark - StoragePoolMappings

@implementation StoragePoolMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[StoragePool class]];
	[mapping mapAttributes:@"access", @"activeDataPools", @"amountMigrated", @"cache", @"collocate", @"continueCopyOnError", @"cRCData", @"delayPeriodForVolumeReuse", @"deviceClassName", @"elapsedMigrationTime", @"estimatedCapacity",@"highMigPct", @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"lowMigPct", @"maximumScratchVolumesAllowed", @"maximumSizeThreshold", @"migrationContinue", @"migrationDelay", @"migrationInProgess", @"migrationProcesses", @"nextStoragePool", @"numberOfScratchVolumesUsed", @"offsiteReclamationLimit", @"operationItemType", @"overflowLocation", @"pctLogical", @"pctMigr", @"pctUtil", @"reclaimStoragePool", @"reclamationInProgress", @"reclamationProcesses", @"reclamationThreshold", @"reclamationType", @"shredCount", @"spaceTriggerUtil", @"storagePoolDataFormat", @"storagePoolName", @"storagePoolType", @"deviceClassAccessStrategie", @"autoCopy", @"deDuplicateData", @"identifyProcess", @"name", nil];

    [mapping mapKeyPath:@"description" toAttribute:@"storagePoolDescription"];
    [mapping mapKeyPath:@"copyStoragePools" toAttribute:@"cpyStoragePools"];
    
    return mapping;
}
@end

#pragma mark - StoragePoolVolumeMappings

@implementation StoragePoolVolumeMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[StoragePoolVolume class]];
	[mapping mapAttributes:@"access", @"beginReclaimPeriod", @"dateBecamePending", @"dateLastRead", @"dateLastWritten", @"deviceClassName", @"driveEncryptionKeyManager", @"endReclaimPeriod", @"estimatedCapacity",@"errorState", @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"mvsLanfreeCapable", @"numberOfReadErrors", @"numberOfTimesMounted", @"numberOfWritableSides", @"numberOfWriteErrors", @"operationItemType", @"pctReclaimableSpace", @"pctUtil", @"scaledCapacityApplied", @"scratchVolume", @"storagePoolName", @"volumeLocation", @"volumeName", @"volumeStatus", @"writePassNumber", @"name", nil];
	return mapping;
}
@end

#pragma mark - StoragePoolSpaceTriggerMappings

@implementation StoragePoolSpaceTriggerMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[StoragePoolSpaceTrigger class]];
	[mapping mapAttributes:@"fullPercentage", @"expansionPercentage", @"expansionPrefix", @"storagePoolName",  @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"operationItemType", @"name", @"deviceClassName", nil];
	return mapping;
}

@end

#pragma mark - TsmAdministratorMappings

@implementation TsmAdministratorMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[TsmAdministrator class]];
	[mapping mapAttributes:@"administratorName", @"analystPrivilege", @"clientAccessPrivilege", @"clientOwnerPrivilege", @"contact", @"emailAddress",@"invalidSignOnCount", @"itemKeys", @"lastAccessDate", @"locked", @"operationItemType", @"operatorPrivilege", @"passwordExpirationPeriod", @"passwordSetDate", @"policyPrivilege", @"profile", @"registeringAdmin", @"registrationDate", @"storagePrivilege", @"systemPrivilege", @"name", nil];
	return mapping;
}
@end

#pragma mark - ServerGroupMappings

@implementation ServerGroupMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ServerGroup class]];
	[mapping mapAttributes:@"groupDescription", @"groupName", @"itemKeys", @"lastUpdate", @"lastUpdateBy", @"name", @"operationItemType", @"profile", nil];
    
    [mapping mapKeyPath:@"groupMembers" toRelationship:@"groupMembers" withMapping:GroupMemberMappings.RKObjectMapping];
    
	return mapping;
}
@end

#pragma mark - TsmSessionMappings

@implementation TsmSessionMappings

+ (RKObjectMapping *)RKObjectMapping {
	RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[TsmSession class]];
	[mapping mapAttributes:@"bytesReceived", @"bytesSent", @"clientName", @"clientPlatform", @"communicationMethod",@"inputMountWait", @"inputVolAccess", @"inputVolWait", @"itemKeys", @"lastVerb", @"mountPointWait", @"operationItemType", @"outputMountWait", @"outputVolAccess", @"outputVolWait", @"ownerName", @"sessionId", @"sessionState", @"sessionType", @"startDate", @"verbState", @"waitTime", @"name", nil];
	return mapping;
}
@end