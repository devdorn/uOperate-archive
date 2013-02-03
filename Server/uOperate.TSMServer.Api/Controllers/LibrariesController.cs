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

            DataFilter dataFilter = new DataFilter(Request.GetQueryNameValuePairs());

            using (var repo = new Repository()) {
                RepositoryResult<Library> reproResult = repo.GetLibrariesForTsmServer(serverId, dataFilter);
                result = new ApiResult {
                    Data = new {
                        Libraries = reproResult.Data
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
                        Libraries = repo.GetUpdatesForOperationItems(serverId, operationItems, OperationItemType.Library)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
