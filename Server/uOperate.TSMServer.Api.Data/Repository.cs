using log4net;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Linq.Dynamic;
using uOperate.TSMServer.Api.Models;
using uOperate.TSMServer.Api.Core;
using uOperate.TSMServer.Api.Core.Dsm;
using System.Threading;
using System.Reflection;

namespace uOperate.TSMServer.Api.Data {
    public class Repository : IDisposable {
        private ILog logger;
        private TsmServer currentServer;
        private DsmadmProcessController tsmController;

        private void InitLogger() {
            log4net.Config.XmlConfigurator.Configure();
            logger = LogManager.GetLogger(GetType().FullName);
        }

        public Repository(string tsmServerId, string username, string password) {
            InitLogger();
            if (string.IsNullOrWhiteSpace(tsmServerId)) {
                // if we have no server id, than we don't run in the context of any tsmserver
                // this could be for eg. when we want the list of tsmserver (out of the configuration file)
                return;
            }

            currentServer = GetTsmServerById(tsmServerId);
            // TODO: Get the user Details form (a) config-file or b) execution context (?)

            // DUMMY!
            currentServer.Version = "5.5";
            currentServer.HostName = "bck-01.intern.urwtec.de";
            if (string.IsNullOrWhiteSpace(username)) {
                username = "admin";
            }
            
            if (string.IsNullOrWhiteSpace(password)) {
                password = "admin2012";
            }

            tsmController = new DsmadmProcessController(username, password, currentServer.HostName);
        }

        public Repository(string tsmServerId) : this(tsmServerId, null, null){}
        public Repository() : this(null) { }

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

        public ExecutionCommand ExecuteCommandOnCurrentTsmServer(ExecutionCommand command) {
            return ExecuteCommandOnTsmServer(currentServer.Id, command);
        }

        private ExecutionCommand ExecuteCommandOnTsmServer(string serverId, ExecutionCommand executeCmd) {
            var result = "";
            try {
                // tsmController.Execute(executeCmd.Command);
                // if Error, than the error message is the result
                // TODO: tel. 12.02.13 > get warnings, infos, and errors back always!
                // Result for the User. Display it on the client
                result = "well done at " + DateTime.Now.TimeOfDay;
            } catch (DsmadmException dsmEx) {
                var formated = dsmEx.FormatedString();
                logger.Error(string.Format("Error in execution command:{0}\n", formated), dsmEx);
                result = formated;
            }
            
            executeCmd.Result = result;
            return executeCmd;
        }
        #endregion

        #region Processes

        public IEnumerable<ActionLogEntry> GetProcessesForTsmServerWithFilter(string serverId, 
            OperationItemType type, BaseOperationItem operationItem) {
            // DUMMY!!!!! We have to Use itemKeys etc!
            var data = DemoData.GetActionLogEntriesForTsmServer(serverId);

            if (type != OperationItemType.NotSet) {
                data = data.Where(al => al.OperationType == type);
            }

            if (operationItem != null) {
                data = data.Where(al => al.OperationItemName.Equals(operationItem.Name, 
                    StringComparison.CurrentCultureIgnoreCase));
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
            var filtered = (filter != null) ? DataFilter.FilterData(data, filter).ToList() : data.ToList();
            return new RepositoryResult<Library> {
                Data = DataFilter.PageData(filtered, filter),
                MaxRecordCount = data.Count()
            };
        }

        public IEnumerable<LibraryVolume> GetLibraryVolumesForLibrary(string serverId, string libraryId, 
            string volumeName, string status, string owner) {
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
                    .FirstOrDefault(lv => lv.Name.Equals(id, StringComparison.CurrentCultureIgnoreCase));
        }

        #endregion

        #region Drives
        public RepositoryResult<Drive> GetDrivesForTsmServer(string serverId, DataFilter filter) {
            var data = DemoData.GetDrivesForTsmServer(serverId);
            var filtered = (filter != null) ? DataFilter.FilterData(data, filter).ToList() : data.ToList();
            return new RepositoryResult<Drive> {
                Data = DataFilter.PageData(filtered, filter),
                MaxRecordCount = data.Count()
            };
        }

        #endregion

        #region STGPools

        public string GetDummyStgPoolsForTsmServer(string serverId) {
            var result = new StringBuilder();
            var storagePool = new StoragePool();
            result.Append("\n\n***LAMBDA ATTRIBUTE TEST***\n\n");
            result.AppendFormat("StoragePoolName = '{0}\n'", storagePool.TsmFieldName(v => v.StoragePoolName));

            PropertyInfo[] propertyInfos = typeof(StoragePool).GetProperties();
            Array.Sort(propertyInfos,
                    delegate(PropertyInfo propertyInfo1, PropertyInfo propertyInfo2) {
                        return propertyInfo1.Name.CompareTo(propertyInfo2.Name);
                    });

            result.Append("\n\n***GENERIC ATTRIBUTE TEST***\n\n");
            foreach (PropertyInfo propertyInfo in propertyInfos) {
                var val = propertyInfo.TsmFieldName<TsmFieldContextAttribute>(true);
                if (val != null) {
                    result.AppendFormat("TsmFieldName = {0}\n", val);
                }
            }

            return result.ToString();
        }

        public RepositoryResult<StoragePool> GetStoragePools(DataFilter filter) {
            // get the rough data from tsmserver without filter
            var roughData = QueryHelper.QueryAllItems<StoragePool>(tsmController, currentServer.Version);

            // do the filtering
            List<StoragePool> data = null;

            if (filter != null) {
                data = DataFilter.FilterData(roughData, filter).ToList();
            } else {
                data = roughData;
            }

            // prepare the result
            var result = new RepositoryResult<StoragePool> {
                Data = DataFilter.PageData(data, filter),
                MaxRecordCount = data.Count()
            };

            return result;
        }

        #endregion

        #region Generic Data Lists

        public RepositoryResult<T> GetListForType<T>(DataFilter filter) {
            // get the rough data from tsmserver without filter
            var roughData = QueryHelper.QueryAllItems<T>(tsmController, currentServer.Version);

            // do the filtering
            List<T> data = null;

            if (filter != null) {
                data = DataFilter.FilterData(roughData, filter).ToList();
            } else {
                data = roughData;
            }

            // prepare the result
            var result = new RepositoryResult<T> {
                Data = DataFilter.PageData(data, filter),
                MaxRecordCount = data.Count()
            };

            return result;
        }

        public RepositoryResult<T> GetUpdatedItem<T>(BaseOperationItem item) {
            var itemResult = QueryHelper.QueryItem<T>(tsmController, item, currentServer.Version);
            var data = new List<T>() { itemResult };

            // prepare the result
            var result = new RepositoryResult<T> {
                Data = data
            };
            return result;
        }

        public RepositoryResult<T> GetUpdatedItems<T>(List<T> items) {
            var data = QueryHelper.QueryItems<T>(tsmController, items, currentServer.Version);
            // prepare the result
            var result = new RepositoryResult<T> {
                Data = data
            };
            return result;
        }

        #endregion

        public IEnumerable<BaseOperationItem> GetUpdatesForOperationItems(string serverId, BaseOperationItems operationItems, OperationItemType operationItemType) {
            return DemoData.GetUpdatesForOperationItems(serverId, operationItems, operationItemType);
        }

        public void Dispose() {
            if (tsmController != null) {
                tsmController.Dispose();
            }
        }

        
    }
}