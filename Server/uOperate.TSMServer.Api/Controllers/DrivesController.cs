using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class DrivesController : AuthorizedApiController {

        public HttpResponseMessage GetDriveById(string serverId, string id) {
            var result = new Result {
                Data = new {
                    Drives = DemoData.GetDrivesForServer(serverId)
                    .FirstOrDefault(d => d.DriveName.Equals(id, StringComparison.CurrentCultureIgnoreCase))
                }
            };

            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetDrivesForServer(string serverId) {
            var result = new Result {
                Data = new {
                    Drives = DemoData.GetDrivesForServer(serverId)
                }
            };
            
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
