namespace uOperate.TSMServer.Api.Models {
    public enum ServerRoles {
        LibraryManager = 1,
        LibraryClient = 2,
        ConfigurationManager = 3,
        EventServer = 4
    }

    public enum ServerStatus {
        Error = 0,
        OK = 1,
        Warning = 2
    }

    public enum ProcessStatus {
        Error = 0,
        Running = 1,
        Waiting = 2
    }

    public enum ProcessHandlingType {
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

