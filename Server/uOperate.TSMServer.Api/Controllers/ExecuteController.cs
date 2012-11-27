using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class ExecuteController : AuthorizedApiController {

        // POST api/servers/[serverId]/execute
        public HttpResponseMessage Post(string serverId, [FromBody] ExecutionCommand command) {
            // do some quick(!) validation and back to client!
            var result = new Result {};
            var commandString = "";
            if (command != null) {
                commandString = command.Command;
            }
            WebApiApplication.Log.Info(string.Format("Command {0} on Server {1}", commandString, serverId));
            return Request.CreateResponse(HttpStatusCode.OK, result);
            // whatever is done with TSM, do it async!
        }
    }
}
