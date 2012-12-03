using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using UOperate.TSMServer.Api.Common.Services;
using UOperate.TSMServer.Api.Data;
using UOperate.TSMServer.Api.Models;

namespace UOperate.TSMServer.Api.Controllers {
    public class LibrariesController : AuthorizedApiController {

        public HttpResponseMessage GetLibraryById(string serverId, string id) {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        Libraries = repo.GetLibraryById(serverId, id)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetLibrariesForServer(string serverId) {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        Libraries = repo.GetLibrariesForTsmServer(serverId)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
