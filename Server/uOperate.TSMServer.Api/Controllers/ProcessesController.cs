using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class ProcessesController : AuthorizedApiController {

        public HttpResponseMessage GetProcessesForServer(string serverId, 
            Enums.OperationItemType type = Enums.OperationItemType.OperationItemTypeNotSet, string filter = "") {

            var data = DemoData.GetActionLogEntriesForServer(serverId);

        
            if (type != Enums.OperationItemType.OperationItemTypeNotSet) {
                data = data.Where(al => al.OperationType == type);
            }

            if (!string.IsNullOrWhiteSpace(filter)) {
                data = data.Where(al => al.OperationItemId.Equals(filter, StringComparison.CurrentCultureIgnoreCase));
            }

            var result = new Result {
                Data = new {
                    OperationItemActionLogEntries = data
                }
            };

            return Request.CreateResponse(HttpStatusCode.OK, result); ;
        }
    }
}
