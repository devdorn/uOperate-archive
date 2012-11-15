using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class ServersController : AuthorizedApiController {

        public HttpResponseMessage GetServerById(string serverId) {
            WebApiApplication.Log.Info("start");
            object result = null;

            try {
                // we need anonymous type because we need a name for the collection in JSON
                var data = new {
                    Servers = DemoData.GetServers().Find(s => s.ServerName.Equals(serverId, StringComparison.CurrentCultureIgnoreCase))
                };
                result = new Result {
                    Data = data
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

        public HttpResponseMessage GetAllServers() {
            WebApiApplication.Log.Info("start");
            //var header = Constants.TOKEN_HEADER;
            //if (Request.Headers.Contains(header)) {
            //    var headerValue = Request.Headers.GetValues(header).First();
            //    WebApiApplication.Log.Info(string.Format("Header {0}={1}", header, headerValue));
            //}

            object result = null;

            try {
                // we need anonymous type because we need a name for the collection in JSON
                var data = new {
                    Servers = DemoData.GetServers()
                };
                result = new Result {
                    Data = data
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

        [HttpPost]
        [ActionName("ServerStatus")]
        public HttpResponseMessage GetServerStatusForLocalServer(List<Server> localServers) {
            WebApiApplication.Log.Info("start");

            
            object result = new Result();

            try {
                //throw new ApplicationException("juhuuuu!");
            } catch (Exception ex) {
                WebApiApplication.Log.Error("Error getting data.", ex);
                throw (ex);
            }

            var response = Request.CreateResponse(HttpStatusCode.OK, result);
            //WebApiApplication.Log.Info(response.Content.ToString());
            return response;
        }
    }
}
