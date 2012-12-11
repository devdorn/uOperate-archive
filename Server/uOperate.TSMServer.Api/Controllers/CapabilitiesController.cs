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
            //foreach (BaseOperationItem item in operationItems.List) {
            //    Logging.Log.Info(string.Format("Request from '{0}' type '{1}' on server '{2}'", 
            //        item.ItemId, item.OperationItemType.ToString("g"), serverId));
            //}

            ApiResult result = null;
            using (var repo = new Repository()) {
                result = new ApiResult {
                    Data = new {
                        Capabilities = repo.GetCapabilitiesForOperationItems(serverId, operationItems)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
