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
    public class ClientSchedulesController : AuthorizedApiController {

        public HttpResponseMessage GetListForServer(string serverId) {
            var repoResult = GetList<ClientSchedule>(serverId);
            var result = new ApiResult {
                Data = new { ClientSchedules = repoResult.Data },
                ResultStatus = {
                    MaxRecordCount = repoResult.MaxRecordCount,
                    MaxFilteredRecordCount = repoResult.MaxFilteredRecordCount
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [HttpPost]
        public HttpResponseMessage GetUpdateForItems(string serverId, [FromBody]BaseOperationItems operationItems) {
            var reproResult = GetList<ClientSchedule>(serverId, operationItems.List, OperationItemType.ClientSchedule);
            var result = new ApiResult {
                Data = new {
                    ClientSchedules = reproResult.Data
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
