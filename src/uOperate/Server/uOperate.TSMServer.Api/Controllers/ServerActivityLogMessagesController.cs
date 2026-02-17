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
    public class ServerActivityLogMessagesController : AuthorizedApiController {

        [HttpGet]
        public HttpResponseMessage FollowActivity(string serverId) {
            ApiResult result = null;
            using (var repo = new Repository(serverId)) {
                var repoResult = repo.FollowServerActivity(DataFilter);
                result = new ApiResult {
                    Data = new { ServerActivityLogMessages = repoResult.Data },
                    ResultStatus = {
                        MaxRecordCount = repoResult.MaxRecordCount,
                        MaxFilteredRecordCount = repoResult.MaxFilteredRecordCount
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}