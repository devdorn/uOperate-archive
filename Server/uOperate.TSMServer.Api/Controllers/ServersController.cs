using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class ServersController : AuthorizedApiController {

        public HttpResponseMessage GetServerById(string serverId) {
            // we need anonymous type because we need a name for the collection in JSON
            var data = new {
                Servers = DemoData.GetServers()
                .FirstOrDefault (s => s.Id.Equals(serverId, StringComparison.CurrentCultureIgnoreCase))
            };
            var result = new Result {
                Data = data
            };

            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetAllServers() {
            // we need anonymous type because we need a name for the collection in JSON
            var data = new {
                Servers = DemoData.GetServers()
            };

            var result = new Result {
                Data = data
            };

            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [HttpPost]
        public HttpResponseMessage GetServerStatus(Servers servers) {
            var newdata = new {
                Servers = DemoData.UpdateServers(servers.List)
            };
            var result = new Result {
                Data = newdata
            };

            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
