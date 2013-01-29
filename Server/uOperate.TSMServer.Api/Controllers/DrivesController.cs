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
    public class DrivesController : AuthorizedApiController {
        public HttpResponseMessage GetDriveById(string serverId, string id) {
            ApiResult result = null;
            using (var repo = new Repository()) {
                result = new ApiResult {
                    Data = new {
                        Drives = repo.GetDriveById(serverId, id)
                    },
                    RecordCount = 1
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetDrivesForServer(string serverId) {
            ApiResult result = null;
            
            DataFilter dataFilter = new DataFilter(Request.GetQueryNameValuePairs());

            using (var repo = new Repository()) {
                result = new ApiResult {
                    Data = new {
                        Drives = repo.GetDrivesForTsmServer(serverId, dataFilter)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

    }
}
