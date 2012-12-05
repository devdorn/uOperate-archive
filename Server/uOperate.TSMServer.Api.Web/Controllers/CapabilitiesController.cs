using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Web.Controllers {
    public class CapabilitiesController : AuthorizedApiController {

        public HttpResponseMessage GetCapabilitiesForServer(string serverId) {
            Result result = null;
            using (var repo = new Repository()) {
                var server = repo.GetTsmServerById(serverId);
                if (server.Status == TsmServerStatus.Error) {
                    result = new Result {
                        ResultStatus = new Status {
                            Code = ResultStatusCodes.Error,
                            Message = Resource.Error_Capability_Server_Error
                        }
                    };
                } else {
                    result = new Result {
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
            //    WebApiApplication.Log.Info(string.Format("Request from '{0}' type '{1}' on server '{2}'", 
            //        item.ItemId, item.OperationItemType.ToString("g"), serverId));
            //}

            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        Capabilities = repo.GetCapabilitiesForOperationItems(serverId, operationItems)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
