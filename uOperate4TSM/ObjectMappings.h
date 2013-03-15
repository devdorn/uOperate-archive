//
//  ObjectMappings.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <RestKit/RestKit.h>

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

@interface ConnectedComputerMappings : ObjectMappings @end

@interface ClientNodeMappings : ObjectMappings @end

@interface ClientOptionSetMappings : ObjectMappings @end

@interface ClientScheduleMappings : ObjectMappings @end

@interface CollocationGroupMappings : ObjectMappings @end

@interface ConnectedServerMappings : ObjectMappings @end

@interface DeviceclassMappings : ObjectMappings @end

@interface DatamoverMappings : ObjectMappings @end

@interface DriveMappings : ObjectMappings @end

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

@interface StoragePoolMappings : ObjectMappings @end

@interface StoragePoolVolumeMappings : ObjectMappings @end

@interface StoragePoolSpaceTriggerMappings : ObjectMappings @end

@interface TsmAdministratorMappings : ObjectMappings @end

@interface TsmSessionMappings : ObjectMappings @end



