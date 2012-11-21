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
            // we need anonymous type because we need a name for the collection in JSON
            var data = new {
                Servers = DemoData.GetServers()
                .FirstOrDefault (s => s.ServerName.Equals(serverId, StringComparison.CurrentCultureIgnoreCase))
            };
            var result = new Result {
                Data = data
            };

            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetAllServers() {
            //var header = Constants.TOKEN_HEADER;
            //if (Request.Headers.Contains(header)) {
            //    var headerValue = Request.Headers.GetValues(header).First();
            //    WebApiApplication.Log.Info(string.Format("Header {0}={1}", header, headerValue));
            //}

            // we need anonymous type because we need a name for the collection in JSON
            var data = new {
                Servers = DemoData.GetServers()
            };
            var result = new Result {
                Data = data
            };

            //return Request.CreateResponse(HttpStatusCode.OK, result);
            // DUMMY!
            return Request.CreateResponse(HttpStatusCode.OK, DemoData.GetServers());
        }

        [HttpPost]
        public HttpResponseMessage GetServerStatus(Servers servers) {

            //if (Request.Content != null) {
            //    var byteResponse = Request.Content.ReadAsByteArrayAsync().Result;
            //    var content = System.Text.UTF8Encoding.UTF8.GetString(byteResponse);
            //    WebApiApplication.Log.Info(string.Format("Content = '{0}'", content));
            //}
           
            var newdata = new {
                Servers = DemoData.UpdateServers(servers.ServerList)
            };
            //var result = new Result {
            //    Data = newdata
            //};

            var result = newdata;

            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
