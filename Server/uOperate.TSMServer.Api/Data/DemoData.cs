using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using UOperate.TSMServer.Api.Models;

namespace UOperate.TSMServer.Api.Data {
    public static class DemoData {

        static string LongDummyText = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce condimentum venenatis molestie. Aliquam pellentesque cursus augue eget ultricies. Donec gravida massa sit amet nisi lacinia vel semper libero hendrerit. Aenean eget diam vitae dui molestie commodo vel vitae sapien. Nullam at leo sed sapien dignissim convallis eget eleifend ipsum. Nunc ornare, diam eget faucibus adipiscing, tortor magna bibendum libero, ac hendrerit diam risus vitae diam. Donec elit enim, hendrerit eget adipiscing a, varius vel neque. Curabitur eget est nec arcu pellentesque pellentesque quis sit amet nunc. Proin velit risus, vehicula et venenatis laoreet, accumsan ac justo. Phasellus varius faucibus odio nec dapibus. Sed ac porttitor turpis. Morbi in nibh quis augue consequat hendrerit.";

        public static IEnumerable<TsmServer> GetTsmServers() {
            var servers = new List<TsmServer>();

            for (int i = 0; i < 20; i++) {
                TsmServer server = new TsmServer {
                    HostName = "TestHost" + i,
                    Roles = new List<TsmServerRoles>
                                {
                                    TsmServerRoles.ConfigurationManager,
                                    TsmServerRoles.LibraryClient,
                                    TsmServerRoles.EventServer,
                                    TsmServerRoles.LibraryManager
                                },
                    ServerName = "Server_" + i,
                    Status = TsmServerStatus.Ok,
                    Version = "7.0"
                };

                if (i % 1 == 0) {
                    server.Status = TsmServerStatus.Ok;
                }

                if (i % 2 == 0) {
                    server.Status = TsmServerStatus.Warning;
                }

                if (i % 3 == 0) {
                    server.Status = TsmServerStatus.Error;
                }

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
                //if (string.IsNullOrWhiteSpace(server.Id)) {
                //    server.Id = string.Empty;
                //}
                var updatedServer = serverListComplete.FirstOrDefault(s => s.Id.Equals(server.Id, StringComparison.CurrentCultureIgnoreCase));
                if (updatedServer != null) {
                    updatedServer.Status = (TsmServerStatus)Enum.Parse(typeof(TsmServerStatus), counter.ToString());
                    serverListUpdated.Add(updatedServer);
                }
            }

            return serverListUpdated;
        }

        public static IEnumerable<ActionLogEntry> GetActionLogEntriesForTsmServer(string serverId) {
            var logEntries = new List<ActionLogEntry>();
            if (string.IsNullOrWhiteSpace(serverId)) {
                return logEntries;
            }

            for (int i = 0; i < 50; i++) {
                var processId = string.Format("{0:0000}", i);
                var logEntry = new ActionLogEntry {
                    ProcessDescription = string.Format("Process called at TsmServer = {0}", serverId),
                    ProcessId = processId,
                    ProcessItemTitle = processId,
                    RequestId = i.ToString(),
                    ProcessStatusText = LongDummyText
                };

                if (i % 3 == 0) {
                    logEntry.ProcessStatus = TsmServerProcessStatus.Waiting;
                    logEntry.OperationType = OperationItemTypes.Library;
                    logEntry.OperationItemId = "LibraryName_" + i + "_" + serverId;
                } else {
                    logEntry.ProcessStatus = TsmServerProcessStatus.Running;
                    logEntry.OperationType = OperationItemTypes.Drive;
                    logEntry.OperationItemId = "DriveName_" + i + "_" + serverId;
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

            var processes = DemoData.GetActionLogEntriesForTsmServer(serverId);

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
                    ElementId = "ElementId",
                    IsOnline = (i % 2 == 0),
                    LastUpdate = DateTime.Now,
                    LastUpdateBy = "LastUpdateBy",
                    LibraryName = "LibraryName " + i,
                    ReadFormats = "ReadFormats",
                    VolumeName = "VolumeName " + i,
                    WriteFormats = "WriteFormats",
                };

                d.HasRunningProcesses = 
                    (processes.FirstOrDefault(p => p.OperationItemId == d.DriveName) != null);

                d.Id = d.DriveName;

                drives.Add(d);
            }

            return drives;
        }

        public static IEnumerable<Library> GetLibrariesForTsmServer(string serverId) {
            var libraries = new List<Library>();

            if (string.IsNullOrWhiteSpace(serverId)) {
                return libraries;
            }

            var processes = DemoData.GetActionLogEntriesForTsmServer(serverId);

            for (int i = 0; i < 100; i++) {
                var libraryName = "LibraryName_" + i + "_" + serverId;
                Library l = new Library {
                    AcsId = 100 * i,
                    Autolabel = "Autolabel",
                    ExternalMgr = "ExternalMgr",
                    IsLanFree = true,
                    IsObeyMountRetention = true,
                    IsRelabelScratch = true,
                    IsResetDrives = true,
                    IsShared = true,
                    LastUpdate = DateTime.Now,
                    LastUpdateBy = "LastUpdateBy",
                    LibraryName = libraryName,
                    LibrarySerial = "LibrarySerial",
                    PrimaryLibMgr = "PrimaryLibMgr",
                    PrivateCategory = i,
                    ScratchCategory = i,
                    WormscratchCat = i,
                    WWNNumber = "WWNNumber"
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

                if (i % 3 == 0) {
                    l.IsShared = true;
                    l.IsLanFree = false;
                    l.IsObeyMountRetention = true;
                    l.IsRelabelScratch = true;
                } else {
                    l.IsShared = false;
                    l.IsLanFree = true;
                    l.IsObeyMountRetention = false;
                    l.IsRelabelScratch = false;
                }

                l.HasRunningProcesses =
                   (processes.FirstOrDefault(p => p.OperationItemId == l.LibraryName) != null);

                l.Id = l.LibraryName;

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

                lv.Id = lv.VolumeName;

                libraryVolumes.Add(lv);
            }
            return libraryVolumes;
        }

        public static IEnumerable<Capability> GetCapabilitiesForTsmServer(string serverId) {
            var data = new List<Capability>();

            data.Add(new Capability(10100));
            data.Add(new Capability(10200));
            return data;
        }

        public static IEnumerable<Capability> GetCapabilitiesForOperationItems(string serverId, BaseOperationItems operationItems) {
            var data = new List<Capability>();

            foreach (BaseOperationItem item in operationItems.List) {
    
                if (item.OperationItemType == OperationItemTypes.Library) {
                    for (int i = 10100; i < 10106; ) {
                        data.Add(new Capability(10100 + ++i));
                    }
                }

                if (item.OperationItemType == OperationItemTypes.Drive) {
                    for (int i = 10200; i < 10204; ) {
                        data.Add(new Capability(10200 + ++i));
                    }
                }
            }
            return data;
        }
    }
}