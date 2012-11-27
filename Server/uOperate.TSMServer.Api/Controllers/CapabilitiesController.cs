using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class CapabilitiesController : AuthorizedApiController {

        public HttpResponseMessage GetCapabilitiesForServer(string serverId) {

            var data = new List<Capability>();

            data.Add(new Capability(10100));
            data.Add(new Capability(10200));

            var result = new Result {
                Data = new {
                    Capabilities = data
                }
            };

            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
