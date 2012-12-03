using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using UOperate.TSMServer.Api.Common.Services;
using UOperate.TSMServer.Api.Data;
using UOperate.TSMServer.Api.Models;

namespace UOperate.TSMServer.Api.Controllers {
    public class ExecuteController : AuthorizedApiController {

        // POST api/servers/[serverId]/execute
        public HttpResponseMessage PostCommand(string serverId, [FromBody] ExecutionCommand command) {
            var commandString = "";
            if (command != null) {
                commandString = command.Command;
            }
            WebApiApplication.Log.Info(string.Format("Command {0} on TsmServer {1}", commandString, serverId));

            var result = new Result();
            using (var repo = new Repository()) {
                var errorString = repo.ExecuteCommandOnTsmServer(serverId, command);
                if (!string.IsNullOrWhiteSpace(errorString)) {
                    var status = new Status { Code = ResultStatusCodes.Error, Message = errorString };
                    result.ResultStatus = status;
                }
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
