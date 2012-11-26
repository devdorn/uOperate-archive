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

        public HttpResponseMessage GetProcessById(string serverId, string id, ProcessHandlingType request = ProcessHandlingType.NotSet) {
            Result result;
            if (request != ProcessHandlingType.NotSet) {
                result = new Result { ResultStatus = new Status { Code = ResultStatusCodes.Ok } };
                return Request.CreateResponse(HttpStatusCode.OK, result);
            }

            result = new Result {
                Data = new {
                    OperationItemActionLogEntries = DemoData.GetActionLogEntriesForServer(serverId)
                    .FirstOrDefault(p => p.ProcessId.Equals(id, StringComparison.CurrentCultureIgnoreCase))
                }
            };

            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetProcessesForServer(string serverId,
            OperationItemTypes type = OperationItemTypes.NotSet, string filter = "") {

            var data = DemoData.GetActionLogEntriesForServer(serverId);

            if (type != OperationItemTypes.NotSet) {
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

            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
