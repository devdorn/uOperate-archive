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

namespace uOperate.TSMServer.Api.Web.Handlers {

    /*
        TODO: handle headers:
     *  User-Agent = uOperate/1.0 
        X-uOperate-AccessToken = 11/29/12, 1:46 PM 
        X-uOperate-AppVersion = 1.0 
        X-uOperate-SystemVersion = 6.0 
     *  X-uOperate-ClientIdentifier = ??
    */

    public class SessionMessageHandler : DelegatingHandler {
        protected async override Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, System.Threading.CancellationToken cancellationToken) {
            Logging.Log.Info("");
            var response = await base.SendAsync(request, cancellationToken);
            return response;
        }
    }
}