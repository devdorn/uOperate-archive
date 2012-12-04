namespace uOperate.TSMServer.Api.Models {
    public enum TsmServerRoles {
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

    public enum TsmServerProcessStatus {
        Error = 0,
        Running = 1,
        Waiting = 2
    }

    public enum TsmServerProcessHandlingType {
        NotSet = -1,
        Cancel = 0,
        Reply = 1
    }

    public enum OperationItemTypes {
        NotSet = -1,
        Unknown,
        Library,
        Drive,
        LibraryVolume
    }

    public enum YesNoTypes {
        No,
        Yes,
        Uncertain
    }

    public enum RetentionInitiations {
        Creation,
        Event
    }

    public enum BackupStates {
        ActiveVersion,
        InactiveVersion,
        Unknown
    }

    public enum ObjectTypes {
        Dir,
        File,
        Image,
        BackupSetFull,
        ImageBase,
        ImageDelta,
        ImageVolExtent,
        ImageVolData,
        ImageObfExtent,
        ImageObgData,
        Unknown,
        GroupBase,
        GroupDiff,
        GroupList,
        Toc,
        BackupSetDiff
    }

    public enum CompressTypes { 
        No,
        Yes,
        Client
    }

    public enum FilespaceRenameTypes {
        No,
        Yes,
        Client
    }
}

