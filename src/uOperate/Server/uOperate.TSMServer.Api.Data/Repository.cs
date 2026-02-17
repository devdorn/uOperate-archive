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
using System.Diagnostics;

namespace uOperate.TSMServer.Api.Data {
    public class Repository : IDisposable {
        private TsmServer currentServer;
        private DsmadmProcessController tsmController;

        public Repository(string tsmServerId, string username, string password) {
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
            foreach (var item in executeResults) {
                result += item + "\n";
            }

            executeCmd.Result = result;

            return executeCmd;
        }
        #endregion

        #region GetServerActivities

        public IEnumerable<ServerActivity> GetServerActivities() {
            /*    
               ActivityType - Typ der Aktivität (P=Process, S=Session, R=Request) 
               Id - Id (Process-Id, Session-Id, Request-Id)
               StartDateTime - Startdatum/Uhrzeit (für Prozesse und Sessions, leer bei Requests)
               Title - Kurzbeschreibung der Aktivität
               Text - Beschreibung der Aktivität
            */
            var queryResult = tsmController.GetServerActivities();

            var data = new List<ServerActivity>();
            foreach (var row in queryResult) {
                var activity = new ServerActivity();
                var typeString = row[0];
                if (typeString.ToLowerInvariant().Equals("s")) {
                    activity.ServerActivityType = ServerActivityType.Session;
                } else if (typeString.ToLowerInvariant().Equals("p")) {
                    activity.ServerActivityType = ServerActivityType.Process;
                } else {
                    activity.ServerActivityType = ServerActivityType.Request;
                }

                activity.Id = row[1];
                activity.StartDate = row[2];
                activity.Title = row[3];
                activity.Description = row[4];

                data.Add(activity);
            }

            return data;
        }

        public RepositoryResult<ServerActivityLogMessage> FollowServerActivity(DataFilter filter) {
            /*    
                Startdatum/Uhrzeit - Datum und Uhrzeit der Meldung
                Severity - der Schweregrad I, W, E, S oder D
                Message-Id - Bspl: ANR0034I
                Message - der Text
            */
            int id = Convert.ToInt32(filter.Filter["activityId"].First());
            ServerActivityType type = (ServerActivityType)Enum.Parse(typeof(ServerActivityType), filter.Filter["serverActivityType"].First());
            var startDate = filter.Filter["startDate"].First();

            var queryResult = new List<string[]>();
            if (type == ServerActivityType.Process) {
                queryResult = tsmController.FollowTheProcess(id, startDate);
            } else if (type == ServerActivityType.Session) {
                queryResult = tsmController.FollowTheSession(id, startDate);
            }

            var data = new List<ServerActivityLogMessage>();
            foreach (var row in queryResult) {
                var log = new ServerActivityLogMessage();

                log.StartDate = row[0];
                log.Severity = row[1];
                log.Id = row[2];
                log.Message = row[3];

                data.Add(log);
            }

            // prepare the result
            var result = new RepositoryResult<ServerActivityLogMessage> {
                Data = DataFilter.PageData(data, filter),
                MaxFilteredRecordCount = data.Count(),
                MaxRecordCount = data.Count()
            };

            return result;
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

        #region Database

        public RepositoryResult<TsmDatabase> GetDatabase() {
            var roughData = QueryHelper.QueryAllItems<TsmDatabase>(tsmController, currentServer.Version);

            // there is only on database
            var database = roughData.FirstOrDefault();

            var dbSpaceTriggers = QueryHelper.QueryAllItems<TsmDatabaseSpaceTrigger>(tsmController, currentServer.Version);
            var dbBackupTriggers = QueryHelper.QueryAllItems<TsmDatabaseBackupTrigger>(tsmController, currentServer.Version);

            if (dbSpaceTriggers.Count == 1) {
                var dbSpaceTrigger = dbSpaceTriggers.First();
                database.MaximumSize = dbSpaceTrigger.MaximumSize;
                database.FullPercentage = dbSpaceTrigger.FullPercentage;
                database.ExpansionPrefix = dbSpaceTrigger.ExpansionPrefix;
                database.MirrorPrefix1 = dbSpaceTrigger.MirrorPrefix1;
                database.MirrorPrefix2 = dbSpaceTrigger.MirrorPrefix2;
                database.SpaceTriggerExists = true;
            }

            if (dbBackupTriggers.Count == 1) {
                var dbBackupTrigger = dbBackupTriggers.First();
                database.Deviceclass = dbBackupTrigger.Deviceclass;
                database.IncrementalDeviceclass = dbBackupTrigger.IncrementalDeviceclass;
                database.LogFullPct = dbBackupTrigger.LogFullPct;
                database.NumIncremental = dbBackupTrigger.NumIncremental;
                database.MinInterval = dbBackupTrigger.MinInterval;
                database.MinLogFree = dbBackupTrigger.MinLogFree;
                database.BackupTriggerExists = true;
            }

            // prepare the result
            var result = new RepositoryResult<TsmDatabase> {
                Data = new List<TsmDatabase>() { database },
                MaxFilteredRecordCount = 1,
                MaxRecordCount = 1
            };

            return result;
        }

        public RepositoryResult<TsmDatabaseLog> GetDatabaseLog() {
            var roughData = QueryHelper.QueryAllItems<TsmDatabaseLog>(tsmController, currentServer.Version);

            // there is only on Log
            var databaseLog = roughData.FirstOrDefault();
            var spaceTriggers = QueryHelper.QueryAllItems<TsmDatabaseLogSpaceTrigger>(tsmController, currentServer.Version);

            if (spaceTriggers.Count == 1) {
                var spaceTrigger = spaceTriggers.First();
                databaseLog.MaximumSize = spaceTrigger.MaximumSize;
                databaseLog.FullPercentage = spaceTrigger.FullPercentage;
                databaseLog.ExpansionPrefix = spaceTrigger.ExpansionPrefix;
                databaseLog.MirrorPrefix1 = spaceTrigger.MirrorPrefix1;
                databaseLog.MirrorPrefix2 = spaceTrigger.MirrorPrefix2;
                databaseLog.SpaceTriggerExists = true;
            }

            // prepare the result
            var result = new RepositoryResult<TsmDatabaseLog> {
                Data = new List<TsmDatabaseLog>() { databaseLog },
                MaxFilteredRecordCount = 1,
                MaxRecordCount = 1
            };

            return result;
        }

        #endregion

        #region ServerScripts

        public RepositoryResult<ServerScript> GetServerScripts(DataFilter filter = null, List<ServerScript> items = null) {
            // get the rough data from tsmserver (without filter, if whereClause is null);
            List<ServerScript> roughData = null;
            RepositoryResult<ServerScript> result = null;

            // get updates for items
            if (items != null) {
                roughData = QueryHelper.QueryItems<ServerScript>(tsmController, items, currentServer.Version);
                // prepare the result
                result = new RepositoryResult<ServerScript> {
                    Data = roughData
                };
            } else {
                // normal select
                roughData = QueryHelper.QueryAllItems<ServerScript>(tsmController, currentServer.Version);

                // do the filtering
                List<ServerScript> filtered = null;

                if (filter != null) {
                    filtered = DataFilter.FilterData(roughData, filter).ToList();
                } else {
                    filtered = roughData;
                }

                // prepare the result
                result = new RepositoryResult<ServerScript> {
                    Data = DataFilter.PageData(filtered, filter),
                    MaxFilteredRecordCount = filtered.Count(),
                    MaxRecordCount = roughData.Count()
                };
            }

            // better after(!) filtering an paging
            var roughCommands = QueryHelper.QueryAllItems<ServerScriptCommand>(tsmController, currentServer.Version);

            foreach (var item in result.Data) {
                var commands = roughCommands.Where(c => c.ScriptName.Equals(item.ScriptName, StringComparison.InvariantCultureIgnoreCase));

                if (commands != null) {
                    // we get linenumber 0, but this ist the same as the description and gets the client confused,
                    // so we get rid of lineNumber 0!
                    item.ServerScriptCommands = commands.Where(o => o.LineNumber > 0).OrderBy(o => o.LineNumber).ToList();
                }
            }

            return result;
        }

        #endregion

        #region ManagementClasses

        public RepositoryResult<ManagementClass> GetManagementClasses(DataFilter filter = null, List<ManagementClass> items = null) {
            // get the rough data from tsmserver (without filter, if whereClause is null);
            List<ManagementClass> roughData = null;
            RepositoryResult<ManagementClass> result = null;

            // get updates for items
            if (items != null) {
                roughData = QueryHelper.QueryItems<ManagementClass>(tsmController, items, currentServer.Version);
                // prepare the result
                result = new RepositoryResult<ManagementClass> {
                    Data = roughData
                };
            } else {
                // normal select
                string whereClause = WhereClauseForSQL<ManagementClass>(filter);
                // get the rough data from tsmserver (without filter, if whereClause is null);
                roughData = QueryHelper.QueryAllItems<ManagementClass>(tsmController, currentServer.Version, whereClause);

                // do the filtering
                List<ManagementClass> filtered = null;

                if (filter != null) {
                    filtered = DataFilter.FilterData(roughData, filter).ToList();
                } else {
                    filtered = roughData;
                }

                // prepare the result
                result = new RepositoryResult<ManagementClass> {
                    Data = DataFilter.PageData(filtered, filter),
                    MaxFilteredRecordCount = filtered.Count(),
                    MaxRecordCount = roughData.Count()
                };
            }

            var buCpyGroups = QueryHelper.QueryAllItems<BuCopyGroup>(tsmController, currentServer.Version);
            var arCpyGroups = QueryHelper.QueryAllItems<ArCopyGroup>(tsmController, currentServer.Version);

            foreach (var item in result.Data) {
                var buCpyGroup = buCpyGroups.Where(cg => cg.DomainName.Equals(item.DomainName, StringComparison.InvariantCultureIgnoreCase)
                    && cg.SetName.Equals(item.SetName, StringComparison.InvariantCultureIgnoreCase)
                    && cg.ClassName.Equals(item.ClassName, StringComparison.InvariantCultureIgnoreCase)).SingleOrDefault();

                var arCpyGroup = arCpyGroups.Where(cg => cg.DomainName.Equals(item.DomainName, StringComparison.InvariantCultureIgnoreCase)
                    && cg.SetName.Equals(item.SetName, StringComparison.InvariantCultureIgnoreCase)
                    && cg.ClassName.Equals(item.ClassName, StringComparison.InvariantCultureIgnoreCase)).SingleOrDefault();

                if (buCpyGroup != null) {
                    CopyGroup cg = new CopyGroup {
                        CpyGroupType = Models.OperationItemType.BuCopyGroup,
                        DomainName = buCpyGroup.DomainName,
                        SetName = buCpyGroup.SetName,
                        ClassName = buCpyGroup.ClassName,
                        CpyGroupName = buCpyGroup.CpyGroupName,
                        VersionsDataExist = buCpyGroup.VersionsDataExist,
                        VersionsDataDeleted = buCpyGroup.VersionsDataDeleted,
                        RetainExtraVersions = buCpyGroup.RetainExtraVersions,
                        RetainOnlyVersions = buCpyGroup.RetainOnlyVersions,
                        CpyMode = buCpyGroup.CpyMode,
                        Serialization = buCpyGroup.Serialization,
                        Frequency = buCpyGroup.Frequency,
                        Destination = buCpyGroup.Destination,
                        TocDestination = buCpyGroup.TocDestination,
                        LastUpdateBy = buCpyGroup.LastUpdateBy,
                        LastUpdate = buCpyGroup.LastUpdate,
                        Profile = buCpyGroup.Profile
                    };

                    if (item.CpyGroups == null) {
                        item.CpyGroups = new List<CopyGroup>();
                    }
                    item.CpyGroups.Add(cg);
                }

                if (arCpyGroup != null) {
                    CopyGroup cg = new CopyGroup {
                        CpyGroupType = Models.OperationItemType.ArCopyGroup,
                        DomainName = arCpyGroup.DomainName,
                        SetName = arCpyGroup.SetName,
                        ClassName = arCpyGroup.ClassName,
                        CpyGroupName = arCpyGroup.CpyGroupName,
                        RetainVersion = arCpyGroup.RetainVersion,
                        Serialization = arCpyGroup.Serialization,
                        Destination = arCpyGroup.Destination,
                        LastUpdateBy = arCpyGroup.LastUpdateBy,
                        LastUpdate = arCpyGroup.LastUpdate,
                        Profile = arCpyGroup.Profile,
                        RetentionInitiation = arCpyGroup.RetentionInitiation,
                        RetainMinimumDays = arCpyGroup.RetainMinimumDays
                    };

                    if (item.CpyGroups == null) {
                        item.CpyGroups = new List<CopyGroup>();
                    }
                    item.CpyGroups.Add(cg);
                }
            }

            return result;
        }

        #endregion

        #region ServerGroups

        public RepositoryResult<ServerGroup> GetServerGroups(DataFilter filter = null, List<ServerGroup> items = null) {
            // get the rough data from tsmserver (without filter, if whereClause is null);
            List<ServerGroup> roughData = null;
            RepositoryResult<ServerGroup> result = null;

            // get updates for items
            if (items != null) {
                roughData = QueryHelper.QueryItems<ServerGroup>(tsmController, items, currentServer.Version);
                // prepare the result
                result = new RepositoryResult<ServerGroup> {
                    Data = roughData
                };
            } else {
                // normal select
                roughData = QueryHelper.QueryAllItems<ServerGroup>(tsmController, currentServer.Version);

                // do the filtering
                List<ServerGroup> filtered = null;

                if (filter != null) {
                    filtered = DataFilter.FilterData(roughData, filter).ToList();
                } else {
                    filtered = roughData;
                }

                // prepare the result
                result = new RepositoryResult<ServerGroup> {
                    Data = DataFilter.PageData(filtered, filter),
                    MaxFilteredRecordCount = filtered.Count(),
                    MaxRecordCount = roughData.Count()
                };
            }

            // better after(!) filtering an paging
            var roughMembers = QueryHelper.QueryAllItems<GroupMember>(tsmController, currentServer.Version);

            foreach (var item in result.Data) {
                var groups = roughMembers.Where(m => m.GroupName.Equals(item.GroupName, StringComparison.InvariantCultureIgnoreCase));

                if (groups != null) {
                    // we get linenumber 0, but this ist the same as the description and gets the client confused,
                    // so we get rid of lineNumber 0!
                    item.GroupMembers = groups.ToList();
                }
            }

            return result;
        }

        public RepositoryResult<GroupMemberName> GetServerGroupMembers() {
            // normal select
            List<ServerGroup> roughDataServerGroups = QueryHelper.QueryAllItems<ServerGroup>(tsmController, currentServer.Version);
            List<ConnectedServer> roughDataServers = QueryHelper.QueryAllItems<ConnectedServer>(tsmController, currentServer.Version);

            List<GroupMemberName> data = new List<GroupMemberName>();

            foreach (var item in roughDataServerGroups) {
                data.Add(new GroupMemberName(item.GroupName));
            }

            foreach (var item in roughDataServers) {
                data.Add(new GroupMemberName(item.ServerName));
            }

            // prepare the result
            RepositoryResult<GroupMemberName> result = new RepositoryResult<GroupMemberName> {
                Data = data.OrderBy(d => d.Name).ToList(),
                MaxFilteredRecordCount = data.Count(),
                MaxRecordCount = data.Count()
            };

            return result;
        }

        #endregion

        #region Generic Data Lists

        public RepositoryResult<T> GetListForType<T>(DataFilter filter) {
            // for some queries it's better to do the filtering on the server. So this function decides when to use 
            // sql where clause
            string whereClause = WhereClauseForSQL<T>(filter);

            // get the rough data from tsmserver (without filter, if whereClause is null);
            var roughData = QueryHelper.QueryAllItems<T>(tsmController, currentServer.Version, whereClause);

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

        private string WhereClauseForSQL<T>(DataFilter filter) {
            string result = null;
            if (filter == null || filter.Filter == null) return null;

            if (typeof(T) == typeof(LibraryVolume)) {
                string value = "";
                string key = "libraryName";
                if (filter.Filter.ContainsKey(key)) {
                    value = filter.Filter[key].First();
                    filter.Filter.Remove(key);
                    result = string.Format("LIBRARY_NAME = '{0}'", value);
                }
            }

            if (typeof(T) == typeof(StoragePoolVolume)) {
                string value = "";
                string key = "storagePoolName";
                if (filter.Filter.ContainsKey(key)) {
                    value = filter.Filter[key].First();
                    filter.Filter.Remove(key);
                    result = string.Format("STGPOOL_NAME = '{0}'", value);
                }
            }

            if (typeof(T) == typeof(PolicySet)) {
                string value = "";
                string key = "domainName";
                if (filter.Filter.ContainsKey(key)) {
                    value = filter.Filter[key].First();
                    filter.Filter.Remove(key);
                    result = string.Format("DOMAIN_NAME = '{0}'", value);
                }
            }

            if (typeof(T) == typeof(ManagementClass)) {
                string value = "";
                string key = "domainName";
                if (filter.Filter.ContainsKey(key)) {
                    value = filter.Filter[key].First();
                    filter.Filter.Remove(key);
                    result = string.Format("DOMAIN_NAME = '{0}'", value);
                }
                key = "setName";
                if (filter.Filter.ContainsKey(key)) {
                    value = filter.Filter[key].First();
                    filter.Filter.Remove(key);
                    var s = string.Format("SET_NAME = '{0}'", value);
                    if (result != null) {
                        result += " AND " + s;
                    } else
                        result = s; 
                }
            }

            if (typeof(T) == typeof(ClientSchedule)) {
                string value = "";
                string key = "domainName";
                if (filter.Filter.ContainsKey(key)) {
                    value = filter.Filter[key].First();
                    filter.Filter.Remove(key);
                    result = string.Format("DOMAIN_NAME = '{0}'", value);
                }
            }

            return result;
        }

        private List<T> HandleDummyData<T>(DataFilter filter) {
            if (typeof(T) == typeof(Library)) {
                return DemoData.GetLibrariesForTsmServer(currentServer.Id).Cast<T>().ToList();
            }

            if (typeof(T) == typeof(Drive)) {
                return DemoData.GetDrivesForTsmServer(currentServer.Id).Cast<T>().ToList();
            }

            if (typeof(T) == typeof(LibraryVolume)) {
                string libraryName = "";
                if (filter.Filter != null && filter.Filter.ContainsKey("libraryName")) {
                    libraryName = filter.Filter["libraryName"].First();
                }
                return DemoData.GetLibraryVolumesForLibrary(currentServer.Id, libraryName).Cast<T>().ToList();
            }

            return new List<T>();
        }

        public void Dispose() {
            if (tsmController != null) {
                tsmController.Dispose();
            }
        }
    }
}