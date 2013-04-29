using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Data {
    public static class DemoData {

        static string LongDummyText = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce condimentum venenatis molestie. Aliquam pellentesque cursus augue eget ultricies. Donec gravida massa sit amet nisi lacinia vel semper libero hendrerit. Aenean eget diam vitae dui molestie commodo vel vitae sapien. Nullam at leo sed sapien dignissim convallis eget eleifend ipsum. Nunc ornare, diam eget faucibus adipiscing, tortor magna bibendum libero, ac hendrerit diam risus vitae diam. Donec elit enim, hendrerit eget adipiscing a, varius vel neque. Curabitur eget est nec arcu pellentesque pellentesque quis sit amet nunc. Proin velit risus, vehicula et venenatis laoreet, accumsan ac justo. Phasellus varius faucibus odio nec dapibus. Sed ac porttitor turpis. Morbi in nibh quis augue consequat hendrerit.";

        public static IEnumerable<TsmServer> GetTsmServers() {
            var servers = new List<TsmServer>();

            for (int i = 0; i < 20; i++) {
                TsmServer server = new TsmServer {
                    HostName = "TestHost" + i,
                    Roles = new List<TsmServerRole>
                                {
                                    TsmServerRole.ConfigurationManager,
                                    TsmServerRole.LibraryClient,
                                    TsmServerRole.EventServer,
                                    TsmServerRole.LibraryManager
                                },
                    ServerName = "Server_" + i,
                    Status = TsmServerStatus.Ok,
                    Version = "7.0"
                };

        
                if (i % 2 == 0) {
                    server.Version = "5.5";
                }

                if (i % 1 == 0) {
                    server.Status = TsmServerStatus.Ok;
                }

                if (i % 2 == 0) {
                    server.Status = TsmServerStatus.Warning;
                }

                if (i % 8 == 0) {
                    server.Status = TsmServerStatus.Error;
                }

                server.HostName = server.HostName + " " + server.Version;
                server.Id = server.ServerName;

                servers.Add(server);
            }
            return servers;
        }

        public static IEnumerable<TsmServer> GetUpdatedTsmServers(IEnumerable<TsmServer> servers) {
            if (servers == null) {
                return new List<TsmServer>();
            }

            IEnumerable<TsmServer> serverListComplete = DemoData.GetTsmServers();
            List<TsmServer> serverListUpdated = new List<TsmServer>();

            var counter = 0;
            var rand = new Random();
            foreach (var server in servers) {
                counter = rand.Next(3);
                //if (string.IsNullOrWhiteSpace(server.Name)) {
                //    server.Name = string.Empty;
                //}
                var updatedServer = serverListComplete.FirstOrDefault(s => s.Id.Equals(server.Id, StringComparison.CurrentCultureIgnoreCase));
                if (updatedServer != null) {
                    updatedServer.Status = (TsmServerStatus)Enum.Parse(typeof(TsmServerStatus), counter.ToString());
                    if (updatedServer.Status == TsmServerStatus.Error) {
                        // to annoing while developing stuff
                        updatedServer.Status = TsmServerStatus.Warning;
                    }
                    serverListUpdated.Add(updatedServer);
                }
            }

            return serverListUpdated;
        }

        public static IEnumerable<ServerActivity> GetServerActivitiesForTsmServer(string serverId) {
            var logEntries = new List<ServerActivity>();
            if (string.IsNullOrWhiteSpace(serverId)) {
                return logEntries;
            }

            for (int i = 0; i < 30; i++) {
                var processId = string.Format("{0:0000}", i);
                var logEntry = new ServerActivity {
                    Description = LongDummyText,
                    Title = string.Format("Process called at TsmServer = {0}", serverId),
                    Id = i.ToString(),
                    ServerActivityType = ServerActivityType.Process
                };

                if (i % 3 == 0) {
                    logEntry.ServerActivityType = ServerActivityType.Request;
                }

                if (i % 4 == 0) {
                    logEntry.ServerActivityType = ServerActivityType.Session;
                }

                logEntries.Add(logEntry);
            }

            return logEntries;
        }

        public static IEnumerable<Drive> GetDrivesForTsmServer(string serverId) {
            var drives = new List<Drive>();

            if (string.IsNullOrWhiteSpace(serverId)) {
                return drives;
            }

            var processes = DemoData.GetServerActivitiesForTsmServer(serverId);

            for (int i = 0; i < 100; i++) {
                var driveName = "DriveName_" + i + "_" + serverId;
                Drive d = new Drive {
                    AcsDriveId = "AcsDriveId",
                    AllocatedTo = "AllocatedTo",
                    CleaningFrequency = "CleaningFrequency",
                    DeviceType = "DeviceType",
                    DriveName = driveName,
                    DriveSerial = "DriveSerial",
                    DriveState = "DriveState",
                    ElementId = i,
                    Online = (i % 2 == 0) ? "Yes" : "No",
                    LastUpdate = DateTime.Now,
                    LastUpdateBy = "LastUpdateBy",
                    LibraryName = "LibraryName " + i,
                    ReadFormats = "ReadFormats",
                    WriteFormats = "WriteFormats",
                };

                d.ItemKeys = d.GetContextKeysForDataBaseQuery();

                if (i % 4 == 0) {
                    d.VolumeName = "VolumeName " + i;
                }

                drives.Add(d);
            }

            return drives;
        }

        public static IEnumerable<Library> GetLibrariesForTsmServer(string serverId) {
            var libraries = new List<Library>();

            if (string.IsNullOrWhiteSpace(serverId)) {
                return libraries;
            }

            var processes = DemoData.GetServerActivitiesForTsmServer(serverId);

            for (int i = 0; i < 100; i++) {
                var libraryName = "LibraryName_" + i + "_" + serverId;
                Library l = new Library {
                    AcsId = 100 * i,
                    Autolabel = "Autolabel",
                    ExternalMgr = "ExternalMgr",
                    LastUpdate = DateTime.Now,
                    LastUpdateBy = "LastUpdateBy",
                    LibraryName = libraryName,
                    LibrarySerial = "LibrarySerial",
                    PrimaryLibMgr = "PrimaryLibMgr",
                    PrivateCategory = i,
                    ScratchCategory = i,
                    WormScratchCat = i
                };

                if (i % 3 == 0) {
                    l.LibraryType = "ACSLS";
                } else if (i % 4 == 0) {
                    l.LibraryType = "MANUAL";
                } else if (i % 5 == 0) {
                    l.LibraryType = "349X";
                } else {
                    l.LibraryType = "SCSI";
                }

                string yesNo = (i % 3 == 0) ? "Yes" : "No";

                l.Shared = yesNo;
                l.LanFree = yesNo;
                l.ObeyMountRetention = yesNo;
                l.RelabelScratch = yesNo;

                l.ItemKeys = l.GetContextKeysForDataBaseQuery();

                libraries.Add(l);
            }
            return libraries;
        }

        public static IEnumerable<LibraryVolume> GetLibraryVolumesForLibrary(string serverId, string libraryId) {
            // librayId should be unique, but we get the server id anyway...
            var libraryVolumes = new List<LibraryVolume>();

            if (string.IsNullOrWhiteSpace(serverId)
                || string.IsNullOrWhiteSpace(libraryId)) {
                return libraryVolumes;
            }

            for (int i = 0; i < 100; i++) {
                LibraryVolume lv = new LibraryVolume {
                    CleaningsLeft = i,
                    DevType = "DevType",
                    HomeElement = i,
                    LastUse = "LastUse",
                    LibraryName = libraryId,
                    MediaType = "MediaType",
                    Owner = serverId,
                    VolumeName = "VolumeName_" + i
                };

                if (i % 2 == 0) {
                    lv.Status = "private";
                } else {
                    lv.Status = "scratch";
                }

                lv.ItemKeys = lv.GetContextKeysForDataBaseQuery();

                libraryVolumes.Add(lv);
            }
            return libraryVolumes;
        }

        public static IEnumerable<Capability> GetCapabilitiesForTsmServer(string serverId) {
            var data = new List<Capability>();

            data.Add(new Capability(10100));
            data.Add(new Capability(10200));
            data.Add(new Capability(10300));
            data.Add(new Capability(10400));
            data.Add(new Capability(20100));
            data.Add(new Capability(20200));
            data.Add(new Capability(20300));
            data.Add(new Capability(30100));
            data.Add(new Capability(30200));
            data.Add(new Capability(30300));
            data.Add(new Capability(30400));
            data.Add(new Capability(40100));
            data.Add(new Capability(40200));
            data.Add(new Capability(40300));
            data.Add(new Capability(40400));
            data.Add(new Capability(50100));
            data.Add(new Capability(50200));
            data.Add(new Capability(50300));
            data.Add(new Capability(50400));
            data.Add(new Capability(60100));
            
            return data;
        }

        public static IEnumerable<Capability> GetCapabilitiesForOperationItems(string serverId, BaseOperationItems operationItems) {
            var data = new List<Capability>();
            //foreach (BaseOperationItem item in operationItems.List) {
            //    int count = 0;
            //    if (item.OperationItemType == OperationItemType.Library) {
            //        for (int i = 10100; i < 10106; i++) {
            //            data.Add(new Capability(10100 + ++count));
            //        }
            //    }

            //    if (item.OperationItemType == OperationItemType.Drive) {
            //        for (int i = 10200; i < 10204; i++) {
            //            data.Add(new Capability(10200 + ++count));
            //        }
            //    }

            //    if (item.OperationItemType == OperationItemType.Datamover) {
            //        for (int i = 10300; i < 10304; i++) {
            //            data.Add(new Capability(10200 + ++count));
            //        }
            //    }

            //    if (item.OperationItemType == OperationItemType.Path) {
            //        for (int i = 10400; i < 10304; i++) {
            //            data.Add(new Capability(10200 + ++count));
            //        }
            //    }

            //    if (item.OperationItemType == OperationItemType.StoragePool) {
            //        for (int i = 20100; i < 20108; i++) {
            //            data.Add(new Capability(20100 + ++count));
            //        }
            //    }

            //    if (item.OperationItemType == OperationItemType.StoragePoolVolume) {
            //        for (int i = 20200; i < 20208; i++) {
            //            data.Add(new Capability(20200 + ++count));
            //        }
            //    }
            //}

            for (int i = 10100; i < 70300; i = i + 100) {
                for (int j = 1; j < 20; j++) {
                    int num = i + j;
                    data.Add(new Capability(num));
                }
            }
            return data;
        }


        public static IEnumerable<BaseOperationItem> GetUpdatesForOperationItems(string serverId,
            BaseOperationItems operationItems, OperationItemType operationItemType) {

            IEnumerable<BaseOperationItem> data = null;
            List<BaseOperationItem> result = new List<BaseOperationItem>();

            if (operationItemType == OperationItemType.Drive) {
                data = DemoData.GetDrivesForTsmServer(serverId);
            }

            if (operationItemType == OperationItemType.Library) {
                data = DemoData.GetLibrariesForTsmServer(serverId);
            }

            foreach (BaseOperationItem item in operationItems.List) {
                BaseOperationItem found = data.Where(o => o.Name.Equals(item.Name)).FirstOrDefault();
                if (found != null) {
                    result.Add(found);
                }
            }

            // .. tbd!

            return result;
        }

        internal static object GetServerActivities(string p) {
            throw new NotImplementedException();
        }
    }
}