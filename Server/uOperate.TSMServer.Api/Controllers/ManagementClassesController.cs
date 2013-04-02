using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Text;
using System.Threading.Tasks;
using System.Web.Http;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class ManagementClassesController : AuthorizedApiController {

        public HttpResponseMessage GetListForServer(string serverId) {
            var repoResult = GetList<ManagementClass>(serverId);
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
            var repoResult = GetList<ManagementClass>(serverId, operationItems.List, OperationItemType.ManagementClass);
            var result = new ApiResult {
                Data = new {
                    ManagementClasses = repoResult.Data
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
