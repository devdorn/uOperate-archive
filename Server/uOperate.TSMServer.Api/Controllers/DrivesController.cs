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
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetDrivesForServer(string serverId) {
            ApiResult result = null;
            
            DataFilter dataFilter = new DataFilter(Request.GetQueryNameValuePairs());

            using (var repo = new Repository()) {
                RepositoryResult<Drive> reproResult = repo.GetDrivesForTsmServer(serverId, dataFilter);

                result = new ApiResult {
                    Data = new {
                        Drives = reproResult.Data
                    },
                    ResultStatus = new ResultStatus {
                        MaxRecordCount = reproResult.MaxRecordCount
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }


        [HttpPost]
        public HttpResponseMessage GetUpdateForOperationItems(string serverId, [FromBody]BaseOperationItems operationItems) {
            ApiResult result = null;
            using (var repo = new Repository()) {
                result = new ApiResult {
                    Data = new {
                        Drives = repo.GetUpdatesForOperationItems(serverId, operationItems, OperationItemType.Drive)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
