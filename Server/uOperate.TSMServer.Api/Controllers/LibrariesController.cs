using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class LibrariesController : AuthorizedApiController {

        public HttpResponseMessage GetLibraryById(string serverId, string id) {
            var result = new Result {
                Data = new {
                    Libraries = DemoData.GetLibrariesForServer(serverId)
                    .FirstOrDefault(l => l.LibraryName.Equals(id, StringComparison.CurrentCultureIgnoreCase))
                }
            };

            return Request.CreateResponse(HttpStatusCode.OK, result); ;
        }

        public HttpResponseMessage GetLibrariesForServer(string serverId) {
            var result = new Result {
                Data = new {
                    Libraries = DemoData.GetLibrariesForServer(serverId)
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);;
        }
    }
}
