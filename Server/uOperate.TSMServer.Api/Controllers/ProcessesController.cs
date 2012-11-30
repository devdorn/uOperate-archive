using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class ProcessesController : AuthorizedApiController {

        [HttpGet]
        public HttpResponseMessage HandleProcess(string serverId, string id, ServerProcessHandlingType request = ServerProcessHandlingType.NotSet) {
            object result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        OperationItemActionLogEntries = repo.HandleProcessEntryForServer(serverId, id, request)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetProcessesForServer(string serverId,
            OperationItemTypes type = OperationItemTypes.NotSet, string id = "") {

            object result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        OperationItemActionLogEntries = repo.GetProcessEntriesForServer(serverId, type, id)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
