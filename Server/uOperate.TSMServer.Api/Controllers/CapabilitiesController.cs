using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class CapabilitiesController : AuthorizedApiController {

        public HttpResponseMessage GetCapabilitiesForServer(string serverId) {
            var data = new List<Capability>();

            data.Add(new Capability(10100));
            data.Add(new Capability(10200));

            var result = new Result {
                Data = new {
                    Capabilities = data
                }
            };

            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [HttpPost]
        public HttpResponseMessage GetCapabilitiesForOperationItem(string serverId, [FromBody]BaseOperationItems operationItems) {
            var data = new List<Capability>();

            foreach (BaseOperationItem item in operationItems.List) {
                WebApiApplication.Log.Info(string.Format("Request from '{0}' type '{1}' on server '{2}'", 
                    item.Title, item.OperationItemType.ToString("g"), serverId));

                if (item.OperationItemType == OperationItemTypes.Library) {
                    for (int i = 10100; i < 10106;) {
                        data.Add(new Capability(10100 + ++i));    
                    }
                    
                }

                if (item.OperationItemType == OperationItemTypes.Drive) {
                    for (int i = 10200; i < 10204;) {
                        data.Add(new Capability(10200 + ++i));
                    }
                }
            }

            var result = new Result {
               /* ResultStatus = new Status {Code = ResultStatusCodes.Error},*/
                Data = new {
                    Capabilities = data
                }
            };

            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
