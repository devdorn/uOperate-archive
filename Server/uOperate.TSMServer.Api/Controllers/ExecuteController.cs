using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class ExecuteController : AuthorizedApiController {

        // POST api/servers/[serverId]/execute
        public HttpResponseMessage PostCommand(string serverId, [FromBody] ExecutionCommand command) {
            var commandString = "";
            if (command != null) {
                commandString = command.Command;
            }
            Logging.Log.InfoFormat("Command {0} on TsmServer {1}", commandString, serverId);

            var result = new ApiResult();
            using (var repo = new Repository(serverId)) {
                var errorString = repo.ExecuteCommandOnCurrentTsmServer(command);
                if (!string.IsNullOrWhiteSpace(errorString)) {
                    var status = new ResultStatus { Code = ResultStatusCodes.Error, Message = errorString };
                    result.ResultStatus = status;
                }
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
