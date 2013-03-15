using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Text;
using System.Threading.Tasks;
using System.Web.Http;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class ServerScriptsController :AuthorizedApiController {

        public HttpResponseMessage GetListForServer(string serverId) {
            RepositoryResult<ServerScript> repoResult = null;
            using (var repo = new Repository(serverId)) {
                repoResult = repo.GetServerScripts(DataFilter);
            }

            var result = new ApiResult {
                Data = new { ServerScripts = repoResult.Data },
                ResultStatus = {
                    MaxRecordCount = repoResult.MaxRecordCount,
                    MaxFilteredRecordCount = repoResult.MaxFilteredRecordCount
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [HttpPost]
        public HttpResponseMessage GetUpdateForItems(string serverId, [FromBody]BaseOperationItems operationItems) {
            RepositoryResult<ServerScript> repoResult = null;
            var inputData = GetTypedBaseoperationItems<ServerScript>(operationItems.List);

            using (var repo = new Repository(serverId)) {
                repoResult = repo.GetServerScripts(null, inputData);
            }
            var result = new ApiResult {
                Data = new {
                    ServerScripts = repoResult.Data
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
