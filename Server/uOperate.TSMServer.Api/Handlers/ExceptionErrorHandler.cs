using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Threading.Tasks;
using System.Web;
using uOperate.TSMServer.Api.Common;

namespace uOperate.TSMServer.Api.Handlers {

    public class ExceptionErrorHandler : DelegatingHandler {
        protected async override Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, System.Threading.CancellationToken cancellationToken) {

            // Call the inner handler.
            var response = await base.SendAsync(request, cancellationToken);
            if (response.StatusCode != HttpStatusCode.OK) {

                var info = BuildLogEntry(request);
                var content = response.Content.ReadAsStringAsync().Result;
                var exception = new ApplicationException(string.Format("{0} Message= '{1}'", info, content));
                LogError(exception);

                ApiResult result = new ApiResult {
                    Data = new string[] { },
                    ResultStatus = new ResultStatus{
                        Code = ResultStatusCodes.Error,
                        Message = Resource.Error_Unexpected
                    }
                };
                response = request.CreateResponse(response.StatusCode, result);
            }
            return response;
        }

        private void LogError(Exception ex) {
            Logging.Log.Error(ex);
        }

        private string BuildLogEntry(HttpRequestMessage request) {
            var routeData = request.GetRouteData();
            var route = "can't get route information.";
            if (routeData != null) {
                route = routeData.Route.RouteTemplate;
            }

            var method = request.Method.Method;
            var url = request.RequestUri.AbsoluteUri;
            return string.Format("{0} {1}, route: {2}", method, url,
                route);
        }
    }

    internal class ErrorMessage {
        public string Message { get; set; }
        public override string ToString() {
            return this.Message;
        }
    }
}