using AttributeRouting;
using AttributeRouting.Web.Http;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
   // [RoutePrefix("api/tsmservers/{serverId}/quickInfos")]
    public class QuickInfosController : AuthorizedApiController {

        //[GET("")]
        public HttpResponseMessage GetQuickInfosForServer(string serverId) {
            ApiResult result = null;
            using (var repo = new Repository(serverId)) {
                result = new ApiResult {
                    Data = new {
                        OperationsQuickInfoEntries = repo.GetQuickInfosForTsmServer()
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        //[GET("{id}/request/{request}")]
        [HttpGet]
        public HttpResponseMessage HandleProcess(string serverId, string id, TsmServerProcessHandlingType request) {
            ApiResult result = null;
            using (var repo = new Repository(serverId)) {
                result = new ApiResult {
                    Data = new {
                        OperationsQuickInfoEntries = repo.HandleProcessForTsmServer(id, request)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}