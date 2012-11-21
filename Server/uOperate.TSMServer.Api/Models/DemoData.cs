using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public static class DemoData {

        public static IEnumerable<Server> GetServers() {
            var servers = new List<Server>();

            for (int i = 0; i < 20; i++) {
                Server server = new Server {
                    HostName = "TestHost" + i,
                    Roles = new List<Enums.ServerRoles>
                                {
                                    Enums.ServerRoles.ServerRoleConfigurationManager,
                                    Enums.ServerRoles.ServerRoleLibraryClient,
                                    Enums.ServerRoles.ServerRoleEventServer,
                                    Enums.ServerRoles.ServerRoleLibraryManager
                                },
                    ServerName = "Server_" + i,
                    Status = Enums.ServerStatus.ServerStatusOK,
                    Version = "7.0"
                };

                if (i % 1 == 0) {
                    server.Status = Enums.ServerStatus.ServerStatusOK;
                }

                if (i % 2 == 0) {
                    server.Status = Enums.ServerStatus.ServerStatusWarning;
                }

                if (i % 3 == 0) {
                    server.Status = Enums.ServerStatus.ServerStatusError;
                }

                servers.Add(server);
            }
            return servers;
        }

        public static IEnumerable<Drive> GetDrivesForServer(string serverId) {
            var drives = new List<Drive>();

            for (int i = 0; i < 100; i++) {
                Drive d = new Drive {
                    AcsDriveId = "AcsDriveId",
                    AllocatedTo = "AllocatedTo",
                    CleaningFrequency = "CleaningFrequency",
                    DeviceType = "DeviceType",
                    DriveName = "DriveName_" + i + "_" + serverId,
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

                drives.Add(d);
            }

            return drives;
        }

        public static IEnumerable<Library> GetLibrariesForServer(string serverId) {
            var libraries = new List<Library>();

            for (int i = 0; i < 100; i++) {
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
                    LibraryName = "LibraryName_" + i + "_" + serverId,
                    LibrarySerial = "LibrarySerial",
                    /* LibraryType = "LibraryType",*/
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

                libraries.Add(l);
            }
            return libraries;
        }

        public static IEnumerable<LibraryVolume> GetLibraryVolumesForLibrary(string serverId, string libraryId) {
            // librayId should be unique, but we get the server id anyway...
            var libraryVolumes = new List<LibraryVolume>();

            for (int i = 0; i < 100; i++) {
                LibraryVolume lv = new LibraryVolume {
                    CleaningsLeft = i,
                    DevType = "DevType",
                    HomeElement = i,
                    LastUse = "LastUse",
                    LibraryName = libraryId,
                    MediaType = "MediaType",
                    Owner = serverId,
                    Status = "Status",
                    VolumeName = "VolumeName_" + i
                };

                libraryVolumes.Add(lv);
            }
            return libraryVolumes;
        }

        public static IEnumerable<Server> UpdateServers(IEnumerable<Server> servers) {

            if (servers == null) {
                return new List<Server>();
            }

            IEnumerable<Server> serverListComplete = DemoData.GetServers();

            List<Server> serverListUpdated = new List<Server>();


            foreach (var server in servers) {
                var updatedServer = serverListComplete.FirstOrDefault(s => s.ServerName.Equals(server.ServerName, StringComparison.CurrentCultureIgnoreCase));

                switch (server.Status) {
                    case Enums.ServerStatus.ServerStatusError:
                        updatedServer.Status = Enums.ServerStatus.ServerStatusOK;
                        break;
                    case Enums.ServerStatus.ServerStatusOK:
                        updatedServer.Status = Enums.ServerStatus.ServerStatusWarning;
                        break;
                    case Enums.ServerStatus.ServerStatusWarning:
                        updatedServer.Status = Enums.ServerStatus.ServerStatusError;
                        break;
                    default:
                        break;
                }

                serverListUpdated.Add(updatedServer);
            }

            return serverListUpdated;
        }
    }
}