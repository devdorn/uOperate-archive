namespace UOperate.TSMServer.Api.Models {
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
}

