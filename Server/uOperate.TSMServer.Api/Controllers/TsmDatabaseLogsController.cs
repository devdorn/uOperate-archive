using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Text;
using System.Threading.Tasks;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class TsmDatabaseLogsController : AuthorizedApiController {
        public HttpResponseMessage GetListForServer(string serverId) {
            var repoResult = GetList<TsmDatabaseLog>(serverId);
            var result = new ApiResult {
                Data = new { TsmDatabaseLogs = repoResult.Data },
                ResultStatus = {
                    MaxRecordCount = repoResult.MaxRecordCount,
                    MaxFilteredRecordCount = repoResult.MaxFilteredRecordCount
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
