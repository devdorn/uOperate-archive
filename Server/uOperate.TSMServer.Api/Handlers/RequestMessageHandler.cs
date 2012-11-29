using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Threading.Tasks;
using System.Web;
using uOperate.TSMServer.Api.Common.Services;

namespace uOperate.TSMServer.Api.Handlers {

    /*
        TODO: handle header:
     *  User-Agent = uOperate/1.0 
        X-uOperate-AccessToken = 11/29/12, 1:46 PM 
        X-uOperate-AppVersion = 1.0 
        X-uOperate-SystemVersion = 6.0 
    */

    public class RequestMessageHandler : DelegatingHandler {

        protected async override Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, System.Threading.CancellationToken cancellationToken) {
            LogRequest(request);
            var response = await base.SendAsync(request, cancellationToken);
            LogResponse(response);
            return response;
        }

        private void LogRequest(HttpRequestMessage request) {
            var route = request.GetRouteData().Route.RouteTemplate;
            var method = request.Method.Method;
            var url = request.RequestUri.AbsoluteUri;
             WebApiApplication.Log.Debug(string.Format("Request: {0} {1}, route: {2}", method, url,
                route));
            WebApiApplication.Log.Debug("Request Headers");
            LogHeaders(request.Headers);
            var requestContent = request.Content.ReadAsStringAsync().Result;
            WebApiApplication.Log.Debug(string.Format("Request Content = {0}", requestContent));
        }

        private void LogResponse(HttpResponseMessage response) {
            WebApiApplication.Log.Debug("Response Headers");
            LogHeaders(response.Headers);
            var responseContent = response.Content.ReadAsStringAsync().Result;
            WebApiApplication.Log.Debug(string.Format("Request Content = {0}", responseContent));
        }

        private void LogHeaders(HttpHeaders headers) {
            foreach (var header in extractHeaders(headers)) {
                WebApiApplication.Log.Debug(string.Format("{0} = {1}", header.Key, header.Value));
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