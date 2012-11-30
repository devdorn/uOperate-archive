namespace uOperate.TSMServer.Api.Models {
    public enum ServerRoles {
        LibraryManager = 1,
        LibraryClient = 2,
        ConfigurationManager = 3,
        EventServer = 4
    }

    public enum ServerStatus {
        Error = 0,
        Ok = 1,
        Warning = 2
    }

    public enum ServerProcessStatus {
        Error = 0,
        Running = 1,
        Waiting = 2
    }

    public enum ServerProcessHandlingType {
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

