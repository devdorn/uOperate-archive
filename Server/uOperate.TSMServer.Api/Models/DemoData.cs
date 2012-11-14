using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public static class DemoData {

        public static Servers GetServers() {
           // throw new ApplicationException();
            
            Servers servers = new Servers();
            servers.ServerList = new List<Server>
            
            {
                    new Server
                        {
                            HostName = "TestHost1",
                            Roles = new List<Enums.ServerRoles>
                                {
                                    Enums.ServerRoles.ServerRoleConfigurationManager,
                                    Enums.ServerRoles.ServerRoleLibraryClient
                                },
                                ServerName = "Server_1",
                                Status = Enums.ServerStatus.ServerStatusOK,
                                Version = "7.0"
                        },
                    new Server
                        {
                            HostName = "TestHost1",
                            Roles = new List<Enums.ServerRoles>
                                {
                                    Enums.ServerRoles.ServerRoleLibraryClient,
                                    Enums.ServerRoles.ServerRoleEventServer
                                },
                                ServerName = "Server_2",
                                Status = Enums.ServerStatus.ServerStatusWarning,
                                Version = "7.0"
                        },
                     new Server
                        {
                            HostName = "TestHost1",
                            Roles = new List<Enums.ServerRoles>
                                {
                                    Enums.ServerRoles.ServerRoleLibraryClient,
                                    Enums.ServerRoles.ServerRoleEventServer
                                },
                                ServerName = "Server_3",
                                Status = Enums.ServerStatus.ServerStatusWarning,
                                Version = "7.0"
                        }
        
                
            };

            return servers;
        }
    }
}