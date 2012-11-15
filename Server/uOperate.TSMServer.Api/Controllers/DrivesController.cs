using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class DrivesController : ApiController {
        public HttpResponseMessage GetDrivesForServer(string serverId) {
            WebApiApplication.Log.Info("start");

            object result = null;

            try {
                // we need anonymous type because we need a name for the collection in JSON
                var data = new {
                    Drives = DemoData.GetDrivesForServer(serverId)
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
            return response;
        }
    }
}
