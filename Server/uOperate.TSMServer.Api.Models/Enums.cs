namespace uOperate.TSMServer.Api.Models {

    public enum TsmServerRole {
        LibraryManager = 1,
        LibraryClient = 2,
        ConfigurationManager = 3,
        EventServer = 4
    }

    public enum TsmServerStatus {
        Error = 0,
        Ok = 1,
        Warning = 2
    }

    public enum OperationItemType {
        NotSet = -1,
        Unknown,
        BaseTsmSchedule,
        AdminSchedule,
        ArCopyGroup,
        Association,
        BackupRestoreNode,
        ClientNode,
        ClientOptionSet,
        ClientSchedule,
        CollocationGroup,
        ConnectedServer,
        TsmDatabaseLog,
        Datamover,
        Drive,
        Library,
        LibraryVolume,
        ManagementClass,
        Path,
        PolicySet,
        TsmProcess,
        ServerScript,
        ServerScriptCommand,
        StoragePool,
        StoragePoolVolume,
        TsmAdministrator,
        TsmSession,
        StoragePoolSpaceTrigger,
        Deviceclass,
        TsmDatabase,
        TsmDatabaseVolume,
        TsmDatabaseLogVolume,
        TsmDatabaseSpaceTrigger,
        TsmDatabaseBackupTrigger,
        TsmDatabaseLogSpaceTrigger,
        ServerOption,
        ServerGroup,
        GroupMember,
        GroupMemberName,
        Domain,
        BuCopyGroup
    }

    public enum ServerActivityType {
        Session,
        Process,
        Request
    }

    //public enum YesNoType {
    //    No,
    //    Yes,
    //    Uncertain
    //}

    //public enum RetentionInitiation {
    //    Creation,
    //    Event
    //}

    //public enum BackupStatus {
    //    ActiveVersion,
    //    InactiveVersion,
    //    Unknown
    //}

    //public enum ObjectType {
    //    Dir,
    //    File,
    //    Image,
    //    BackupSetFull,
    //    ImageBase,
    //    ImageDelta,
    //    ImageVolExtent,
    //    ImageVolData,
    //    ImageObfExtent,
    //    ImageObgData,
    //    Unknown,
    //    GroupBase,
    //    GroupDiff,
    //    GroupList,
    //    Toc,
    //    BackupSetDiff
    //}

    //public enum CompressType {
    //    No,
    //    Yes,
    //    Client
    //}

    //public enum FilespaceRenameType {
    //    No,
    //    Yes,
    //    Client
    //}

    public enum DeviceClassAccessStrategie {
        Sequential,
        Random
    }
}

