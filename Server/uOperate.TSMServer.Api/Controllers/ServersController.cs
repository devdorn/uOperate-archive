using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class ServersController : AuthorizedApiController {

        public HttpResponseMessage GetServerById(string serverId) {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        Servers = repo.GetServerById(serverId)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetAllServers() {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        Servers = repo.GetServers()
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [HttpPost]
        public HttpResponseMessage GetServerStatus(Servers servers) {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        Servers = repo.GetUpdatedServers(servers)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
