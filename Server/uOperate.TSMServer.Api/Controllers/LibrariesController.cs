using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class LibrariesController : AuthorizedApiController {

        public HttpResponseMessage GetLibraryById(string serverId, string id) {
            ApiResult result = null;
            using (var repo = new Repository()) {
                result = new ApiResult {
                    Data = new {
                        Libraries = repo.GetLibraryById(serverId, id)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetLibrariesForServer(string serverId) {
            ApiResult result = null;
            DataFilter filter = null;
            using (var repo = new Repository()) {
                result = new ApiResult {
                    Data = new {
                        Libraries = repo.GetLibrariesForTsmServer(serverId, filter)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
