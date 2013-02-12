using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class StoragePoolsController : AuthorizedApiController {

        public HttpResponseMessage GetStoragePoolsForServer(string serverId) {
            ApiResult result = null;

            RepositoryResult<StoragePool> reproResult;
            using (var repo = new Repository(serverId)) {
                reproResult = repo.GetListForType<StoragePool>(DataFilter);

                result = new ApiResult {
                    Data = new { StoragePools = reproResult.Data },
                    ResultStatus = { MaxRecordCount = reproResult.MaxRecordCount }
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
                        StoragePools = repo.GetUpdatesForOperationItems(serverId, operationItems, OperationItemType.StoragePool)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
