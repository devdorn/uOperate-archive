using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class ProcessesController : AuthorizedApiController {

        public HttpResponseMessage GetProcessById(string serverId, string id) {
            object result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        OperationItemActionLogEntries = repo.GetProcessById(serverId, id)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetProcessesForServer(string serverId) {
            object result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        OperationItemActionLogEntries = repo.GetProcessesForServer(serverId)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        //[HttpGet]
        //public HttpResponseMessage HandleProcess(string serverId, string id, ServerProcessHandlingType request) {
        //    object result = null;
        //    using (var repo = new Repository()) {
        //        result = new Result {
        //            Data = new {
        //                OperationItemActionLogEntries = repo.HandleProcessForServer(serverId, id, request)
        //            }
        //        };
        //    }
        //    return Request.CreateResponse(HttpStatusCode.OK, result);
        //}

        //public HttpResponseMessage GetProcessesForServerAndOperationItemType(string serverId, OperationItemTypes type) {
        //    object result = null;
        //    using (var repo = new Repository()) {
        //        result = new Result {
        //            Data = new {
        //                OperationItemActionLogEntries = repo.GetProcessesForServerWithFilter(serverId, type, null)
        //            }
        //        };
        //    }
        //    return Request.CreateResponse(HttpStatusCode.OK, result);
        //}

        public HttpResponseMessage GetProcessesForServerAndOperationItem(string serverId, string itemId, OperationItemTypes type) {
            object result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        OperationItemActionLogEntries = repo.GetProcessesForServerWithFilter(serverId, type, itemId)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}