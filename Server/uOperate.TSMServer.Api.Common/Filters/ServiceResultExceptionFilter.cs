using log4net;
using System;
using System.Net;
using System.Net.Http;
using System.Web.Http.Filters;
using uOperate.TSMServer.Api.Common.Services;

namespace uOperate.TSMServer.Api.Common.Filters {
    public class ServiceResultExceptionFilter : ExceptionFilterAttribute {

        public override void OnException(HttpActionExecutedContext context) {
            // TODO: check for special Errors! Don't throw all Messages
            // unfiltered to the client!
            // try some localised Default Message!
          
            Result result = new Result(ResultStatusCodes.Error, context.Exception.Message);
            context.Response =  context.Request.CreateResponse(HttpStatusCode.OK, result);
            base.OnException(context);
        }
    }
}
