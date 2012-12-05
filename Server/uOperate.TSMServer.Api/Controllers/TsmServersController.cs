using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Web.Controllers {
    public class TsmServersController : AuthorizedApiController {

        public HttpResponseMessage GetServerById(string serverId) {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        TsmServers = repo.GetTsmServerById(serverId)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetAllServers() {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        TsmServers = repo.GetTsmServers()
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [HttpPost]
        public HttpResponseMessage GetServerStatus(TsmServers servers) {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        TsmServers = repo.GetUpdatedTsmServers(servers)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
