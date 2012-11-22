namespace uOperate.TSMServer.Api.Models {
    public static class Enums {

        public enum ServerRoles {
            ServerRoleLibraryManager = 1,
            ServerRoleLibraryClient = 2,
            ServerRoleConfigurationManager = 3,
            ServerRoleEventServer = 4
        }

        public enum ServerStatus {
            ServerStatusError = 0,
            ServerStatusOK = 1,
            ServerStatusWarning = 2
        }

        public enum ProcessStatus {
            ProcessStatusCompletedError = 0,
            ProcessStatusRunning = 1,
            ProcessStatusWaiting = 2
        }

        public enum OperationItemType {
            OperationItemTypeNotSet = -1,
            OperationItemTypeUnknown,
            OperationItemTypeLibrary,
            OperationItemTypeDrive,
            OperationItemTypeLibraryVolume
        }
    }
}

