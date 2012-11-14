using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class ServersController : AuthorizedApiController {

        public HttpResponseMessage GetAllServer() {
            WebApiApplication.Log.Info("start");
            //var header = Constants.TOKEN_HEADER;
            //if (Request.Headers.Contains(header)) {
            //    var headerValue = Request.Headers.GetValues(header).First();
            //    WebApiApplication.Log.Info(string.Format("Header {0}={1}", header, headerValue));
            //}

            object result = null;

            try {
                var data = DemoData.GetServers();
                result = new Result {
                    Data = data,
                    ResultStatus = { 
                     Code = ResultStatusCodes.Ok,
                     Message = "Alles gut"
                    }
                };

            } catch (Exception ex) {
                WebApiApplication.Log.Error("Error getting data.", ex);
                result = new Result {
                    ResultStatus = {
                        Code = ResultStatusCodes.Error,
                        Message = ex.Message
                    }
                };
            }

            var response = Request.CreateResponse(HttpStatusCode.OK, result);
            //WebApiApplication.Log.Info(response.Content.ToString());
            return response;
        }
    }
}
