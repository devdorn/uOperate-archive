using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class ServersController : AuthorizedApiController {

        private Server[] _servers = new Server[]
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
                    
            };

        public HttpResponseMessage GetAllServer()
        {
            string header = Constants.TOKEN_HEADER;
            var headerValue = "";
            if (Request.Headers.Contains(header))
            {
                headerValue = Request.Headers.GetValues(header).First();
            }

            WebApiApplication.Log.Info(string.Format("Header {0}={1}", header, headerValue));

            var response = Request.CreateResponse(HttpStatusCode.OK, _servers);
            //response.Headers.Remove(header);
            //response.Headers.Add(header, "1hh" + headerValue);
            return response;
        }

    }
}
