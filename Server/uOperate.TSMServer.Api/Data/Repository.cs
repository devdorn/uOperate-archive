using log4net;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Data {
    public class Repository : IDisposable {
        protected ILog Logger;

        private void InitLogger() {
            log4net.Config.XmlConfigurator.Configure();
            Logger = LogManager.GetLogger(GetType().FullName);
        }

        public Repository() {
            InitLogger();
        }
        #region Server
        public IEnumerable<Server> GetServers() {
            return DemoData.GetServers();
        }

        public Server GetServerById(string id) {
            return DemoData.GetServers()
                    .FirstOrDefault(s => s.Id.Equals(id, StringComparison.CurrentCultureIgnoreCase));
        }

        public IEnumerable<Server> GetUpdatedServers(Servers servers) {
            return DemoData.GetUpdatedServers(servers.List);
        }

        public string ExecuteCommandOnServer(string serverId, ExecutionCommand command) {
            var result = string.Empty;

            // if Error, than the error message is the result

            return result;
        }

        #endregion

        #region Processes

        public IEnumerable<ActionLogEntry> GetProcessesForServerWithFilter(string serverId, OperationItemTypes type, string itemId) {
            var data = DemoData.GetActionLogEntriesForServer(serverId);

            if (type != OperationItemTypes.NotSet) {
                data = data.Where(al => al.OperationType == type);
            }

            if (!string.IsNullOrWhiteSpace(itemId)) {
                data = data.Where(al => al.OperationItemId.Equals(itemId, StringComparison.CurrentCultureIgnoreCase));
            }

            return data;
        }

        public ActionLogEntry HandleProcessForServer(string serverId, string id, ServerProcessHandlingType type) {
            switch (type) {
                case ServerProcessHandlingType.NotSet:
                    break;
                case ServerProcessHandlingType.Cancel:
                    break;
                case ServerProcessHandlingType.Reply:
                    break;
                default:
                    break;
            }

            var data = DemoData.GetActionLogEntriesForServer(serverId)
                    .FirstOrDefault(p => p.ProcessId.Equals(id, StringComparison.CurrentCultureIgnoreCase));

            return data;
        }

        public IEnumerable<ActionLogEntry> GetProcessesForServer(string serverId) {
            return DemoData.GetActionLogEntriesForServer(serverId);
        }

        public ActionLogEntry GetProcessById(string serverId, string id) {
            return DemoData.GetActionLogEntriesForServer(serverId).FirstOrDefault(ae => ae.ProcessId.Equals(id, StringComparison.CurrentCultureIgnoreCase));
        }

        #endregion

        #region Capabilites
        public IEnumerable<Capability> GetCapabilitiesForServer(string serverId) {
            return DemoData.GetCapabilitiesForServer(serverId);
        }

        public IEnumerable<Capability> GetCapabilitiesForOperationItems(string serverId, BaseOperationItems operationItems) {
            return DemoData.GetCapabilitiesForOperationItems(serverId, operationItems);
        }
        #endregion

        #region Libraries
        public IEnumerable<Library> GetLibrariesForServer(string serverId) {
            return DemoData.GetLibrariesForServer(serverId);
        }

        public Library GetLibraryById(string serverId, string id) {
            return DemoData.GetLibrariesForServer(serverId)
                    .FirstOrDefault(l => l.Id.Equals(id, StringComparison.CurrentCultureIgnoreCase));
        }

        public IEnumerable<LibraryVolume> GetLibraryVolumesForLibrary(string serverId, string libraryId, string volumeName, string status, string owner) {
            var data = DemoData.GetLibraryVolumesForLibrary(serverId, libraryId);

            if (!string.IsNullOrWhiteSpace(volumeName)) {
                data = data.Where(lv => lv.VolumeName.Contains(volumeName));
            }

            if (!string.IsNullOrWhiteSpace(status)) {
                data = data.Where(lv => lv.Status.Equals(status, StringComparison.CurrentCultureIgnoreCase));
            }

            if (!string.IsNullOrWhiteSpace(owner)) {
                data = data.Where(lv => lv.Owner.Equals(owner, StringComparison.CurrentCultureIgnoreCase));
            }

            return DemoData.GetLibraryVolumesForLibrary(serverId, libraryId);
        }

        public LibraryVolume GetLibraryVolumeById(string serverId, string libraryId, string id) {
            return DemoData.GetLibraryVolumesForLibrary(serverId, libraryId)
                    .FirstOrDefault(lv => lv.Id.Equals(id, StringComparison.CurrentCultureIgnoreCase));
        }

        #endregion

        #region Drives
        public IEnumerable<Drive> GetDrivesForServer(string serverId) {
            return DemoData.GetDrivesForServer(serverId);
        }

        public Drive GetDriveById(string serverId, string id) {
            return DemoData.GetDrivesForServer(serverId)
                       .FirstOrDefault(d => d.Id.Equals(id, StringComparison.CurrentCultureIgnoreCase));
        }

        #endregion

        public void Dispose() { }

        public void Save() { }
    }
}