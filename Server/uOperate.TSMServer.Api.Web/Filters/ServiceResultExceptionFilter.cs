using log4net;
using System;
using System.Net;
using System.Net.Http;
using System.Web.Http.Controllers;
using System.Web.Http.Filters;
using uOperate.TSMServer.Api.Common;
using uOperate.TSMServer.Api.Common.Services;

namespace uOperate.TSMServer.Api.Web.Filters {
    public class ServiceResultExceptionFilter : ExceptionFilterAttribute {

        public override void OnException(HttpActionExecutedContext context) {
            // TODO: check for special Errors! Don't throw all Messages
            // unfiltered to the client!
       
            var info = BuildLogEntry(context.ActionContext);

            Logging.Log.Error(string.Format("\n{0}\n", info), context.Exception);

            Result result = new Result(ResultStatusCodes.Error, Resource.Error_Unexpected);
            context.Response =  context.Request.CreateResponse(HttpStatusCode.OK, result);
            base.OnException(context);
        }

        private string BuildLogEntry(HttpActionContext actionContext) {
            var route = actionContext.Request.GetRouteData().Route.RouteTemplate;
            var method = actionContext.Request.Method.Method;
            var url = actionContext.Request.RequestUri.AbsoluteUri;
            var controllerName = actionContext.ActionDescriptor.ControllerDescriptor.ControllerName;
            var actionName = actionContext.ActionDescriptor.ActionName;

            return string.Format("{0} {1}, route: {2}, controller:{3}, action:{4}", method, url, 
                route, controllerName, actionName);
        }
    }
}
