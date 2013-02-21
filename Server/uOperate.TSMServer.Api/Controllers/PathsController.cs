using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class PathsController : AuthorizedApiController {

        public HttpResponseMessage GetListForServer(string serverId) {
            var repoResult = GetList<Path>(serverId);
            var result = new ApiResult {
                Data = new { Paths = repoResult.Data },
                ResultStatus = {
                    MaxRecordCount = repoResult.MaxRecordCount,
                    MaxFilteredRecordCount = repoResult.MaxFilteredRecordCount
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [HttpPost]
        public HttpResponseMessage GetUpdateForItems(string serverId, [FromBody]BaseOperationItems operationItems) {
            var reproResult = GetList<Path>(serverId, operationItems.List, OperationItemType.Path);
            var result = new ApiResult {
                Data = new {
                    Paths = reproResult.Data
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
