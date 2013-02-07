using log4net;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Linq.Dynamic;
using uOperate.TSMServer.Api.Models;
using uOperate.TSMServer.Api.Core.Dsm;
using System.Threading;
using System.Reflection;

namespace uOperate.TSMServer.Api.Data {
    public class Repository : IDisposable {
        protected ILog Logger;
        private Guid context;
        private TsmServer currentServer;

        private void InitLogger() {
            log4net.Config.XmlConfigurator.Configure();
            Logger = LogManager.GetLogger(GetType().FullName);
        }

        public Repository(string tsmServerId) {
            InitLogger();
            currentServer = GetTsmServerById(tsmServerId);
            // DUMMY!
            currentServer.HostName = "bck-01.intern.urwtec.de";
            if (currentServer != null) {
                context = DsmadmProcessController.CreateProcessInstance("admin", "admin2012", currentServer.HostName);
            }
        }

        public Repository() : this(null) {}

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

        public string ExecuteCommandOnCurrentTsmServer(ExecutionCommand command) {
            return ExecuteCommandOnTsmServer(currentServer.Id, command);
        }

        private string ExecuteCommandOnTsmServer(string serverId, ExecutionCommand command) {
            var result = string.Empty;
            try {
                if (context != null) {
                    DsmadmProcessController.Execute(context, command.Command);                    
                }
                // if Error, than the error message is the result
            } catch (DsmadmException dsmEx) {
                Logger.Error("Error in execution command", dsmEx);
                result = dsmEx.Message;
            }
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
            var result = new StringBuilder();
            var storagePool = new StoragePool();
            result.Append("\n\n***LAMBDA ATTRIBUTE TEST***\n\n");
            result.AppendFormat("StoragePoolName = '{0}\n'", storagePool.TsmFieldName(v => v.StoragePoolName));
            result.AppendFormat("StoragePoolType = '{0}'\n", storagePool.TsmFieldType(v => v.StoragePoolType));

            PropertyInfo[] propertyInfos = typeof(StoragePool).GetProperties();
            Array.Sort(propertyInfos,
                    delegate(PropertyInfo propertyInfo1, PropertyInfo propertyInfo2) {
                        return propertyInfo1.Name.CompareTo(propertyInfo2.Name);
                    });

            result.Append("\n\n***GENERIC ATTRIBUTE TEST***\n\n");
            foreach (PropertyInfo propertyInfo in propertyInfos) {
                var val = propertyInfo.TsmFieldName<TsmDatabaseFieldAttribute>(true);
                if (val != null) {
                    result.AppendFormat("TsmFieldName = {0}\n", val);    
                }
                var t = propertyInfo.TsmFieldType<TsmDatabaseFieldAttribute>(true);
                if (t != null) {
                    result.AppendFormat("TsmFieldType = {0}\n", t);
                }
            }

            return result.ToString();  
        }

        public object GetStoragePoolById(string serverId, string id) {
            throw new NotImplementedException();
        }

        public RepositoryResult<StoragePool> GetStoragePoolsForCurrentTsmServer(DataFilter dataFilter) {
            var result = new RepositoryResult<StoragePool>();

            var data = QueryTsm<StoragePool>();

            result.Data = data;
            result.MaxRecordCount = data.Count();

            return result;
        }
        #endregion

        public IEnumerable<BaseOperationItem> GetUpdatesForOperationItems(string serverId, BaseOperationItems operationItems, OperationItemType operationItemType) {
            return DemoData.GetUpdatesForOperationItems(serverId, operationItems, operationItemType);
        }

        public string GetTsmTableName<T>() {
            var attr = typeof(T).GetCustomAttribute(typeof(TsmDatabaseTableNameAttribute));
            string result;

            if (attr != null) {
                result = (attr as TsmDatabaseTableNameAttribute).Name;
            } else {
                result = typeof(T).Name;
            }
            return result;
        }

        public List<T> QueryTsm<T>() where T : BaseOperationItem {
            if (context == null)
                throw new ApplicationException("no process started");
            
            List<T> result = new List<T>();

            PropertyInfo[] propertyInfos = typeof(T).GetProperties();
            string tableName = GetTsmTableName<T>();

            Array.Sort(propertyInfos,
                    delegate(PropertyInfo propertyInfo1, PropertyInfo propertyInfo2) {
                        return propertyInfo1.Name.CompareTo(propertyInfo2.Name);
                    });

            List<PropertyInfo> queriedProperties = new List<PropertyInfo>();
            var fieldsString = new StringBuilder();
            foreach (PropertyInfo propertyInfo in propertyInfos) {
                var val = propertyInfo.TsmFieldName<TsmDatabaseFieldAttribute>(true);
                if (val != null) {
                    fieldsString.AppendFormat("{0}, ", val);
                    queriedProperties.Add(propertyInfo);
                }
            }

            var formatString = "select {0} from {1}";
            //"select * from stgpools"
            var queryText = fieldsString.ToString().TrimEnd(new []{' ', ','});
            var query = string.Format(formatString, queryText, tableName);

            var queryResult = DsmadmProcessController.Query(context, query);

            foreach (var row in queryResult) {
                var newObject = (T)Activator.CreateInstance(typeof(T));
                var pi = queriedProperties;
                var fieldCounter = 0;
                foreach (var columnValue in row) {
                    queriedProperties[fieldCounter].SetValue(newObject, columnValue);
                    fieldCounter++;
                }
                result.Add(newObject);
            }
            return result;
        }

        public void Dispose() {
            if (context != null && context != Guid.Empty) {
               DsmadmProcessController.Shutdown(); 
            }
        }

        public void Save() { }
    }
}