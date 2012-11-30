using AttributeRouting;
using AttributeRouting.Web.Http;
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
    [RoutePrefix("api/servers/{serverId}/processes")]
    public class ProcessesController : AuthorizedApiController {

        [GET("")]
        public HttpResponseMessage GetProcessesForServer(string serverId) {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        OperationItemActionLogEntries = repo.GetProcessesForServer(serverId)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [GET("{id}")]
        public HttpResponseMessage GetProcessById(string serverId, string id) {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        OperationItemActionLogEntries = repo.GetProcessById(serverId, id)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [GET("{id}/request/{request}")]
        [HttpGet]
        public HttpResponseMessage HandleProcess(string serverId, string id, ServerProcessHandlingType request) {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        OperationItemActionLogEntries = repo.HandleProcessForServer(serverId, id, request)
                    }
                };
            }
            result.Data = request.ToString("g");
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [GET("type/{type}")]
        public HttpResponseMessage GetProcessesForServerAndOperationItemType(string serverId, OperationItemTypes type) {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        OperationItemActionLogEntries = repo.GetProcessesForServerWithFilter(serverId, type, null)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [GET("item/{itemId}")]
        public HttpResponseMessage GetProcessesForServerAndOperationItem(string serverId, string itemId) {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        OperationItemActionLogEntries = repo.GetProcessesForServerWithFilter(serverId, OperationItemTypes.NotSet, itemId)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}