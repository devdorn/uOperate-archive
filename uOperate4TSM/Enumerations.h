//
//  LibraryVolumesSelectionMode.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

typedef enum OperationItemType {
	OperationItemTypeUnknown,
	OperationItemTypeBaseTsmSchedule,
	OperationItemTypeAdminSchedule,
	OperationItemTypeArCopyGroup,
	OperationItemTypeAssociation,
	OperationItemTypeBackupRestoreNode,
	OperationItemTypeClientNode,
	OperationItemTypeClientOptionSet,
	OperationItemTypeClientSchedule,
	OperationItemTypeCollocationGroup,
	OperationItemTypeConnectedServer,
	OperationItemTypeTsmDatabaseLog,
	OperationItemTypeDatamover,
	OperationItemTypeDrive,
	OperationItemTypeLibrary,
	OperationItemTypeLibraryVolume,
	OperationItemTypeManagementClass,
	OperationItemTypePath,
	OperationItemTypePolicySet,
	OperationItemTypeTsmProcess,
	OperationItemTypeServerScript,
    OperationItemTypeServerScriptCommand,
	OperationItemTypeStoragePool,
	OperationItemTypeStoragePoolVolume,
	OperationItemTypeTsmAdministrator,
	OperationItemTypeTsmSession,
    OperationItemTypeStoragePoolSpaceTrigger,
    OperationItemTypeDeviceclass,
    OperationItemTypeTsmDatabase,
    OperationItemTypeTsmDatabaseVolume,
    OperationItemTypeTsmDatabaseLogVolume,
    OperationItemTypeTsmDatabaseSpaceTrigger,
    OperationItemTypeTsmDatabaseBackupTrigger,
    OperationItemTypeTsmDatabaseLogSpaceTrigger,
    OperationItemTypeServerOption,
    OperationItemTypeServerGroup,
    OperationItemTypeGroupMember,
    OperationItemTypeGroupMemberName,
    OperationItemTypeDomain,
    OperationItemTypeBuCopyGroup

} OperationItemType;

typedef enum LibraryVolumesSelectionMode{
    LibraryVolumesSelectionModeNone = -1,
    LibraryVolumesSelectionModeVolumeName = 0,
    LibraryVolumesSelectionModeVOLRange = 1,
    LibraryVolumesSelectionModeVOLList = 2
} LibraryVolumesSelectionMode;

typedef enum SortDirection{
    SortDirectionAscending,
    SortDirectionDescending
} SortDirection;

//typedef enum YesNoType{
//    YesNoTypeNo,
//    YesNoTypeYes,
//    YesNoTypeUncertain
//} YesNoType;

//typedef enum RetentionInitiation{
//    RetentionInitiationCreation,
//    RetentionInitiationEvent
//} RetentionInitiation;
//
//typedef enum BackupStatus{
//    BackupStatusActiveVersion,
//    BackupStatusInactiveVersion,
//    BackupStatusUnknown
//} BackupStatus;
//
//typedef enum ObjectType{
//    ObjectTypeDir,
//    ObjectTypeFile,
//    ObjectTypeImage,
//    ObjectTypeBackupSetFull,
//    ObjectTypeImageBase,
//    ObjectTypeImageDelta,
//    ObjectTypeImageVolExtent,
//    ObjectTypeImageVolData,
//    ObjectTypeImageObfExtent,
//    ObjectTypeImageObgData,
//    ObjectTypeUnknown,
//    ObjectTypeGroupBase,
//    ObjectTypeGroupDiff,
//    ObjectTypeGroupList,
//    ObjectTypeToc,
//    ObjectTypeBackupSetDiff
//} ObjectType;
//
//typedef enum CompressType{
//    CompressTypeNo,
//    CompressTypeYes,
//    CompressTypeClient
//} CompressType;
//
//typedef enum FilespaceRenameType{
//    FilespaceRenameTypeNo,
//    FilespaceRenameTypeYes,
//    FilespaceRenameTypeClient
//} FilespaceRenameType;
//

typedef enum DeviceClassAccessStrategie{
    DeviceClassAccessStrategieSequential,
    DeviceClassAccessStrategieRandom
} DeviceClassAccessStrategie;

