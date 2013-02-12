using AttributeRouting;
using AttributeRouting.Web.Http;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    [RoutePrefix("api/tsmservers/{serverId}/processes")]
    public class ProcessesController : AuthorizedApiController {

        [GET("")]
        public HttpResponseMessage GetProcessesForServer(string serverId) {
            ApiResult result = null;
            using (var repo = new Repository()) {
                result = new ApiResult {
                    Data = new {
                        OperationItemActionLogEntries = repo.GetProcessesForTsmServer(serverId)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [GET("{id}")]
        public HttpResponseMessage GetProcessById(string serverId, string id) {
            ApiResult result = null;
            using (var repo = new Repository()) {
                result = new ApiResult {
                    Data = new {
                        OperationItemActionLogEntries = repo.GetProcessById(serverId, id)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [GET("{id}/request/{request}")]
        [HttpGet]
        public HttpResponseMessage HandleProcess(string serverId, string id, TsmServerProcessHandlingType request) {
            ApiResult result = null;
            using (var repo = new Repository()) {
                result = new ApiResult {
                    Data = new {
                        OperationItemActionLogEntries = repo.HandleProcessForTsmServer(serverId, id, request)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [GET("type/{type}")]
        public HttpResponseMessage GetProcessesForServerAndOperationItemType(string serverId, OperationItemType type) {
            ApiResult result = null;
            using (var repo = new Repository()) {
                result = new ApiResult {
                    Data = new {
                        OperationItemActionLogEntries = repo.GetProcessesForTsmServerWithFilter(serverId, type, null)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }


        [HttpPost]
        [POST("items")]
        public HttpResponseMessage GetProcessesForServerAndOperationItem(string serverId, 
            [FromBody]BaseOperationItems operationItems) {
            ApiResult result = null;
            using (var repo = new Repository()) {
                result = new ApiResult {
                    Data = new {
                        OperationItemActionLogEntries = repo.GetProcessesForTsmServerWithFilter(serverId, OperationItemType.NotSet, operationItems.List.First())
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}