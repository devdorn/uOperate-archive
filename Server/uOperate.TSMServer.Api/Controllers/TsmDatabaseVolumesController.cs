using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Text;
using System.Threading.Tasks;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class TsmDatabaseVolumesController : AuthorizedApiController {
        public HttpResponseMessage GetListForServer(string serverId) {
            var repoResult = GetList<TsmDatabaseVolume>(serverId);
            var result = new ApiResult {
                Data = new { TsmDatabaseVolumes = repoResult.Data },
                ResultStatus = {
                    MaxRecordCount = repoResult.MaxRecordCount,
                    MaxFilteredRecordCount = repoResult.MaxFilteredRecordCount
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
