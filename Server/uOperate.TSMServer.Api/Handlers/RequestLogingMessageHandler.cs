using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Threading.Tasks;
using System.Web;
using uOperate.TSMServer.Api.Common;
using uOperate.TSMServer.Api.Common.Services;

namespace uOperate.TSMServer.Api.Handlers {
    public class RequestLogingMessageHandler : DelegatingHandler {

        protected async override Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, System.Threading.CancellationToken cancellationToken) {
            if (Logging.Log.IsDebugEnabled) {
                LogRequest(request);
                var response = await base.SendAsync(request, cancellationToken);
                LogResponse(response);
                return response;
            }
            return await base.SendAsync(request, cancellationToken);
        }

        private void LogRequest(HttpRequestMessage request) {
            var routeData = request.GetRouteData();
            var route = "can't get route information.";
            if (routeData != null) {
                route = routeData.Route.RouteTemplate;
            }
            var method = request.Method.Method;
            var url = request.RequestUri.AbsoluteUri;
             Logging.Log.Debug(string.Format("Request: {0} {1}, route: {2}", method, url,
                route));
            Logging.Log.Debug("Request Headers");
            LogHeaders(request.Headers);
            var requestContent = request.Content.ReadAsStringAsync().Result;
            Logging.Log.Debug(string.Format("Request Content = {0}", requestContent));
        }

        private void LogResponse(HttpResponseMessage response) {
            Logging.Log.Debug("Response Headers");
            LogHeaders(response.Headers);
            var responseContent = response.Content.ReadAsStringAsync().Result;
            Logging.Log.Debug(string.Format("Response Content = {0}", responseContent));
        }

        private void LogHeaders(HttpHeaders headers) {
            foreach (var header in extractHeaders(headers)) {
                Logging.Log.Debug(string.Format("{0} = {1}", header.Key, header.Value));
            }
        }

        private Dictionary<string, string> extractHeaders(HttpHeaders headers) {
            Dictionary<string, string> dict = new Dictionary<string, string>();
            foreach (var i in headers.ToList()) {
                if (i.Value != null) {
                    string header = string.Empty;
                    foreach (var j in i.Value) {
                        header += j + " ";
                    }
                    dict.Add(i.Key, header);
                }
            }
            return dict;
        } 
    }
}