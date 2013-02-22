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

        public Repository(string tsmServerId) : this(tsmServerId, null, null) { }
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
            var executeResults = tsmController.Execute(executeCmd.Command);
            // if Error, than the error message is the result
            //result = "well done at " + DateTime.Now.TimeOfDay;

            foreach (var item in executeResults) {
                result += item.ToString() + "\n";
            }

            executeCmd.Result = result;
            return executeCmd;
        }
        #endregion

        #region QuickInfos

        public IEnumerable<OperationsQuickInfoEntry> GetQuickInfos() {
            var data = DemoData.GetQuickInfosForTsmServer(currentServer.Id);
            return data;
        }

        public OperationsQuickInfoEntry HandleProcessForTsmServer(string id, TsmServerProcessHandlingType type) {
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

            var data = DemoData.GetQuickInfosForTsmServer(currentServer.Id)
                    .FirstOrDefault(p => p.ProcessId.Equals(id, StringComparison.CurrentCultureIgnoreCase));

            return data;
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

        #region Generic Data Lists

        public List<T> HandleDummyData<T>(DataFilter filter) {
            if (typeof(T) == typeof(Library)) {
                return DemoData.GetLibrariesForTsmServer(currentServer.Id).Cast<T>().ToList();
            }

            if (typeof(T) == typeof(Drive)) {
                return DemoData.GetDrivesForTsmServer(currentServer.Id).Cast<T>().ToList();
            }

            if (typeof(T) == typeof(LibraryVolume)) {
                string libraryName = "";
                if (filter.Filter.ContainsKey("libraryName")) {
                    libraryName = filter.Filter["libraryName"];
                }
                return DemoData.GetLibraryVolumesForLibrary(currentServer.Id, libraryName).Cast<T>().ToList();
            }

            return new List<T>();
        }


        public RepositoryResult<T> GetListForType<T>(DataFilter filter) {
            // get the rough data from tsmserver without filter
            var roughData = QueryHelper.QueryAllItems<T>(tsmController, currentServer.Version);

            // DUMMY!!
            if (roughData.Count == 0) {
                roughData = HandleDummyData<T>(filter);
            }

            // do the filtering
            List<T> filtered = null;

            if (filter != null) {
                filtered = DataFilter.FilterData(roughData, filter).ToList();
            } else {
                filtered = roughData;
            }

            // prepare the result
            var result = new RepositoryResult<T> {
                Data = DataFilter.PageData(filtered, filter),
                MaxFilteredRecordCount = filtered.Count(),
                MaxRecordCount = roughData.Count()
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