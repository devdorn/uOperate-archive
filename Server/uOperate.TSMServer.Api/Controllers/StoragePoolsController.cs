using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class StoragePoolsController : AuthorizedApiController {

        public HttpResponseMessage GetListForServer(string serverId) {
            var repoResult = GetList<StoragePool>(serverId);
            var result = new ApiResult {
                Data = new { StoragePools = repoResult.Data },
                ResultStatus = {
                    MaxRecordCount = repoResult.MaxRecordCount,
                    MaxFilteredRecordCount = repoResult.MaxFilteredRecordCount
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [HttpPost]
        public HttpResponseMessage GetUpdateForItems(string serverId, [FromBody]BaseOperationItems operationItems) {
            var reproResult = GetList<StoragePool>(serverId, operationItems.List, OperationItemType.StoragePool);
            var result = new ApiResult {
                Data = new {
                    StoragePools = reproResult.Data
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
