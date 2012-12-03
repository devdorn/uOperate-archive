using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using UOperate.TSMServer.Api.Common.Services;
using UOperate.TSMServer.Api.Data;
using UOperate.TSMServer.Api.Models;

namespace UOperate.TSMServer.Api.Controllers {
    public class DrivesController : AuthorizedApiController {

        public HttpResponseMessage GetDriveById(string serverId, string id) {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        Drives = repo.GetDriveById(serverId, id)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetDrivesForServer(string serverId) {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        Drives = repo.GetDrivesForTsmServer(serverId)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
