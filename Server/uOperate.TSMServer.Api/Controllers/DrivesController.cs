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

        public HttpResponseMessage GetDrivesForServer(string serverId) {
            ApiResult result = null;
            
            using (var repo = new Repository()) {
                RepositoryResult<Drive> repoResult = repo.GetDrivesForTsmServer(serverId, DataFilter);

                result = new ApiResult {
                    Data = new {
                        Drives = repoResult.Data
                    },
                    ResultStatus = new ResultStatus {
                        MaxRecordCount = repoResult.MaxRecordCount,
                        MaxFilteredRecordCount = repoResult.MaxFilteredRecordCount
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
