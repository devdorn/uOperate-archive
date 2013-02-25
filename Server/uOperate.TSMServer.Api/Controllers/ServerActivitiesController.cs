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
    public class ServerActivitiesController : AuthorizedApiController {

        public HttpResponseMessage GetServerActivitiesForServer(string serverId) {
            ApiResult result = null;
            using (var repo = new Repository(serverId)) {
                result = new ApiResult {
                    Data = new {
                        ServerActivities = repo.GetServerActivities()
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [HttpGet]
        public HttpResponseMessage FollowActivity(string serverId, int id, string startDate, ActivityType type) {
            ApiResult result = null;
            using (var repo = new Repository(serverId)) {
                result = new ApiResult {
                    Data = new {
                        ServerActivityLogMessages = repo.FollowServerActivity(id, type, startDate)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

    }
}