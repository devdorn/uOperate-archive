using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public static class DemoData {

        public static List<Server> GetServers() {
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

        public static List<Drive> GetDrivesForServer(string serverId) {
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
    }
}