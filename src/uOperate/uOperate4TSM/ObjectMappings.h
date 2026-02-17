//
//  ObjectMappings.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <RestKit/RestKit.h>
#import "ActionCommand.h"
#import "RequestResultStatus.h"
#import "TsmServer.h"
#import "TsmServers.h"
#import "OperationItemRefreshPostRequest.h"
#import "Capability.h"
#import "ServerActivity.h"
#import "ServerActivityLogMessage.h"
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
#import "TsmDatabaseLog.h"
#import "Datamover.h"
#import "Drive.h"
#import "Library.h"
#import "LibraryVolume.h"
#import "ManagementClass.h"
#import "Path.h"
#import "PolicySet.h"
#import "TsmProcess.h"
#import "ServerScript.h"
#import "ServerScriptCommand.h"
#import "StoragePool.h"
#import "StoragePoolVolume.h"
#import "TsmAdministrator.h"
#import "TsmSession.h"
#import "StoragePoolSpaceTrigger.h"
#import "TsmDatabaseVolume.h"
#import "TsmDatabase.h"
#import "TsmDatabaseLogVolume.h"
#import "Deviceclass.h"
#import "ServerOption.h"
#import "GroupMemberName.h"
#import "GroupMember.h"
#import "ServerGroup.h"
#import "BuCopyGroup.h"
#import "Domain.h"
#import "CopyGroup.h"


@interface ObjectMappings : NSObject
+ (RKObjectMapping *)RKObjectMapping;
@end

@interface ResultStatusMappings : ObjectMappings @end

@interface TsmServerMappings : ObjectMappings @end

@interface TsmServersMappings : ObjectMappings @end

@interface OperationItemRefreshPostRequestMappings : ObjectMappings @end

@interface OperationItemRefreshPostRequestWrapperMappings : ObjectMappings @end

@interface ActionCommandMappings : ObjectMappings @end

@interface CapabilityMappings : ObjectMappings @end

@interface CapabilityPostRequestMappings : ObjectMappings @end

@interface CapabilityPostRequestWrapperMappings : ObjectMappings @end

@interface ServerActivityMappings : ObjectMappings @end

@interface ServerActivityLogMessageMappings : ObjectMappings @end


/* OperationItems */

@interface AdminScheduleMappings : ObjectMappings @end

@interface ArCopyGroupMappings : ObjectMappings @end

@interface AssociationMappings : ObjectMappings @end

@interface BackupRestoreNodeMappings : ObjectMappings @end

@interface BuCopyGroupMappings : ObjectMappings @end

@interface CopyGroupMappings : ObjectMappings @end

@interface ConnectedComputerMappings : ObjectMappings @end

@interface ClientNodeMappings : ObjectMappings @end

@interface ClientOptionSetMappings : ObjectMappings @end

@interface ClientScheduleMappings : ObjectMappings @end

@interface CollocationGroupMappings : ObjectMappings @end

@interface ConnectedServerMappings : ObjectMappings @end

@interface DeviceclassMappings : ObjectMappings @end

@interface DatamoverMappings : ObjectMappings @end

@interface DriveMappings : ObjectMappings @end

@interface DomainMappings : ObjectMappings @end

@interface GroupMemberMappings : ObjectMappings @end

@interface GroupMemberNameMappings : ObjectMappings @end

@interface LibraryMappings : ObjectMappings @end

@interface LibraryVolumeMappings : ObjectMappings @end

@interface ManagementClassMappings : ObjectMappings @end

@interface PathMappings : ObjectMappings @end

@interface PolicySetMappings : ObjectMappings @end

@interface TsmDatabaseLogMappings : ObjectMappings @end

@interface TsmDatabaseMappings : ObjectMappings @end

@interface TsmDatabaseVolumeMappings : ObjectMappings @end

@interface TsmDatabaseLogVolumeMappings : ObjectMappings @end

@interface TsmProcessMappings : ObjectMappings @end

@interface ServerScriptMappings : ObjectMappings @end

@interface ServerScriptCommandMappings : ObjectMappings @end

@interface ServerOptionMappings : ObjectMappings @end

@interface ServerGroupMappings : ObjectMappings @end

@interface StoragePoolMappings : ObjectMappings @end

@interface StoragePoolVolumeMappings : ObjectMappings @end

@interface StoragePoolSpaceTriggerMappings : ObjectMappings @end

@interface TsmAdministratorMappings : ObjectMappings @end

@interface TsmSessionMappings : ObjectMappings @end



