using log4net;
using System;
using System.Net;
using System.Net.Http;
using System.Web.Http.Controllers;
using System.Web.Http.Filters;
using uOperate.TSMServer.Api.Common;
using uOperate.TSMServer.Api.Core;
using uOperate.TSMServer.Api.Core.Dsm;

namespace uOperate.TSMServer.Api.Filters {
    public class ServiceResultExceptionFilter : ExceptionFilterAttribute {

        public override void OnException(HttpActionExecutedContext context) {
            var info = BuildLogEntry(context.ActionContext);

            var errorLogString = "";
            var errorMessageString = "";

            if (context.Exception is DsmadmException) {
                errorLogString = ((DsmadmException)context.Exception).FormatedString();
                errorMessageString = errorLogString;
            } else { 
                errorLogString = string.Format("\n{0}\n", info);
                errorMessageString = Resource.Error_Unexpected;
            }

            Logging.Log.Error(errorLogString, context.Exception);

            ApiResult result = new ApiResult {
                Data = new string[]{},
                ResultStatus = new ResultStatus {
                    Code = ResultStatusCodes.Error,
                    Message =errorMessageString
                }
            };
            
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
