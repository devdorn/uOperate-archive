using log4net;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Linq.Dynamic;
using uOperate.TSMServer.Api.Models;
using uOperate.TSMServer.Api.Core.Dsm;
using System.Threading;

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

        #region TsmServer
        public IEnumerable<TsmServer> GetTsmServers() {
            return DemoData.GetTsmServers();
        }

        public TsmServer GetTsmServerById(string id) {
            return DemoData.GetTsmServers()
                    .FirstOrDefault(s => s.Id.Equals(id, StringComparison.CurrentCultureIgnoreCase));
        }

        public IEnumerable<TsmServer> GetUpdatedTsmServers(TsmServers servers) {
            return DemoData.GetUpdatedTsmServers(servers.List);
        }

        public string ExecuteCommandOnTsmServer(string serverId, ExecutionCommand command) {
            var result = string.Empty;

            // if Error, than the error message is the result

            return result;
        }

        #endregion

        #region Processes

        public IEnumerable<ActionLogEntry> GetProcessesForTsmServerWithFilter(string serverId, OperationItemType type, string itemId) {
            var data = DemoData.GetActionLogEntriesForTsmServer(serverId);

            if (type != OperationItemType.NotSet) {
                data = data.Where(al => al.OperationType == type);
            }

            if (!string.IsNullOrWhiteSpace(itemId)) {
                data = data.Where(al => al.OperationItemId.Equals(itemId, StringComparison.CurrentCultureIgnoreCase));
            }

            return data;
        }

        public ActionLogEntry HandleProcessForTsmServer(string serverId, string id, TsmServerProcessHandlingType type) {
            switch (type) {
                case TsmServerProcessHandlingType.NotSet:
                    break;
                case TsmServerProcessHandlingType.Cancel:
                    break;
                case TsmServerProcessHandlingType.Reply:
                    break;
                default:
                    break;
            }

            var data = DemoData.GetActionLogEntriesForTsmServer(serverId)
                    .FirstOrDefault(p => p.ProcessId.Equals(id, StringComparison.CurrentCultureIgnoreCase));

            return data;
        }

        public IEnumerable<ActionLogEntry> GetProcessesForTsmServer(string serverId) {
            return DemoData.GetActionLogEntriesForTsmServer(serverId);
        }

        public ActionLogEntry GetProcessById(string serverId, string id) {
            return DemoData.GetActionLogEntriesForTsmServer(serverId).FirstOrDefault(ae => ae.ProcessId.Equals(id, StringComparison.CurrentCultureIgnoreCase));
        }

        #endregion

        #region Capabilites
        public IEnumerable<Capability> GetCapabilitiesForTsmServer(string serverId) {
            return DemoData.GetCapabilitiesForTsmServer(serverId);
        }

        public IEnumerable<Capability> GetCapabilitiesForOperationItems(string serverId, BaseOperationItems operationItems) {
            return DemoData.GetCapabilitiesForOperationItems(serverId, operationItems);
        }
        #endregion

        #region Libraries
        public RepositoryResult<Library> GetLibrariesForTsmServer(string serverId, DataFilter filter) {
            var data = DemoData.GetLibrariesForTsmServer(serverId);
            return new RepositoryResult<Library> {
                Data = DataFilter.FilterData(data.AsQueryable(), filter).Cast<Library>().ToList(),
                MaxRecordCount = data.Count()
            };
        }

        public Library GetLibraryById(string serverId, string id) {
            return DemoData.GetLibrariesForTsmServer(serverId)
                    .FirstOrDefault(l => l.ItemId.Equals(id, StringComparison.CurrentCultureIgnoreCase));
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

            return data;
        }

        public LibraryVolume GetLibraryVolumeById(string serverId, string libraryId, string id) {
            return DemoData.GetLibraryVolumesForLibrary(serverId, libraryId)
                    .FirstOrDefault(lv => lv.ItemId.Equals(id, StringComparison.CurrentCultureIgnoreCase));
        }

        #endregion

        #region Drives
        public RepositoryResult<Drive> GetDrivesForTsmServer(string serverId, DataFilter filter) {
            var data = DemoData.GetDrivesForTsmServer(serverId);
            return new RepositoryResult<Drive> {
                Data = DataFilter.FilterData(data.AsQueryable(), filter).Cast<Drive>().ToList(),
                MaxRecordCount = data.Count()
            };
        }

        public Drive GetDriveById(string serverId, string id) {
            return DemoData.GetDrivesForTsmServer(serverId)
                       .FirstOrDefault(d => d.ItemId.Equals(id, StringComparison.CurrentCultureIgnoreCase));
        }

        #endregion

        #region STGPools

        public string GetDummyStgPoolsForTsmServer(string serverId) {
            //var interpreter = new DsmadmCommandProcessor();

            //sAutoResetEvent waitHandle = new AutoResetEvent(false);
            var result = new StringBuilder();

            //interpreter.TcpServerAddress = "bck-01.intern.urwtec.de";
            //interpreter.TcpPort = 1500;
            //interpreter.UserId = "admin";
            //interpreter.Password = "admin2012";
            //interpreter.TabDelimited = true;
            //interpreter.ProcessEnded += (sender, e) => {
            //    // waitHandle.Set();
            //    var x = e;
            //};

            //interpreter.OutputAvailable += (sender, e) => {
            //    var data = new List<StoragePool>();
            //    var records = e.Data.Split('\t');
            //    foreach (string l in records) {
            //       // if (l.Trim() != "") {
            //            var fields = l.Split('\t');
            //            foreach (string s in fields) {
            //                // TODO: fill object
            //                result.AppendFormat("Feldwert = {0} ", s);
            //            }
            //      //  }
            //    }
            
            //};


            //interpreter.StartProcess();
            //interpreter.WriteTo("select * from stgpools");
            //interpreter.WriteTo("quit");
            //interpreter.DsmadmcProcess.WaitForExit();

          

            //swaitHandle.WaitOne();
            return result.ToString();  
        }

       

        public object GetStoragePoolById(string serverId, string id) {
            throw new NotImplementedException();
        }

        public RepositoryResult<Library> GetStoragePoolsForTsmServer(string serverId, DataFilter dataFilter) {
            throw new NotImplementedException();
        }
        #endregion

        public IEnumerable<BaseOperationItem> GetUpdatesForOperationItems(string serverId, BaseOperationItems operationItems, OperationItemType operationItemType) {
            return DemoData.GetUpdatesForOperationItems(serverId, operationItems, operationItemType);
        }

        public void Dispose() { }

        public void Save() { }

       
    }
}