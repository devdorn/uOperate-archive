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
    public class ManagementClassesController : AuthorizedApiController {

        public HttpResponseMessage GetListForServer(string serverId) {
            RepositoryResult<ManagementClass> repoResult = null;
            using (var repo = new Repository(serverId)) {
                repoResult = repo.GetManagementClasses(DataFilter);
            }

            var result = new ApiResult {
                Data = new { ManagementClasses = repoResult.Data },
                ResultStatus = {
                    MaxRecordCount = repoResult.MaxRecordCount,
                    MaxFilteredRecordCount = repoResult.MaxFilteredRecordCount
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [HttpPost]
        public HttpResponseMessage GetUpdateForItems(string serverId, [FromBody]BaseOperationItems operationItems) {
            RepositoryResult<ManagementClass> repoResult = null;
            var inputData = GetTypedBaseoperationItems<ManagementClass>(operationItems.List);

            using (var repo = new Repository(serverId)) {
                repoResult = repo.GetManagementClasses(null, inputData);
            }
            var result = new ApiResult {
                Data = new {
                    ManagementClasses = repoResult.Data
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
