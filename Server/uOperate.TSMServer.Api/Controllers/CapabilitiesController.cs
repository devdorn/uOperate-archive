using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class CapabilitiesController : AuthorizedApiController {

        public HttpResponseMessage GetCapabilitiesForServer(string serverId) {
            ApiResult result = null;
            using (var repo = new Repository()) {
                var server = repo.GetTsmServerById(serverId);
                if (server.Status == TsmServerStatus.Error) {
                    result = new ApiResult {
                        ResultStatus = new ResultStatus {
                            Code = ResultStatusCodes.Error,
                            Message = Resource.Error_Capability_Server_Error
                        }
                    };
                } else {
                    result = new ApiResult {
                        Data = new {
                            Capabilities = repo.GetCapabilitiesForTsmServer(serverId)
                        }
                    };
                }
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [HttpPost]
        public HttpResponseMessage GetCapabilitiesForOperationItem(string serverId, [FromBody]BaseOperationItems operationItems) {
            ApiResult result = null;
            using (var repo = new Repository()) {
                var data = repo.GetCapabilitiesForOperationItems(serverId, operationItems);
                result = new ApiResult {
                    Data = new {
                        Capabilities = data
                    },
                    ResultStatus = new ResultStatus {
                        MaxRecordCount = data.Count()
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
