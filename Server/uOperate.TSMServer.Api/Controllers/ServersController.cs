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

            return Request.CreateResponse(HttpStatusCode.OK, result); ;
        }

        [HttpPost]
        public HttpResponseMessage GetServerStatusForLocalServer(bool status,
            List<Server> localServers) {

            var result = new Result();

            // DUMMY!!
            //result.ResultStatus.Code = ResultStatusCodes.Error;

            //try {
            // TEST! 
            // throw new ApplicationException("whatever");
            //} catch (Exception ex) {
            //    WebApiApplication.Log.Error("Error getting data.", ex);
            //    //throw (ex);
            //}

            var response = Request.CreateResponse(HttpStatusCode.OK, result);
            return response;
        }
    }
}
