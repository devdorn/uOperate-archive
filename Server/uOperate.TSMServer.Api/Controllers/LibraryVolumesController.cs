using AttributeRouting;
using AttributeRouting.Web.Http;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Linq.Expressions;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Web.Controllers {
    [RoutePrefix("api/tsmservers/{serverId}/libraries/{libraryId}/libraryvolumes")]
    public class LibraryVolumesController : AuthorizedApiController {

        [GET("{id}")]
        public HttpResponseMessage GetLibraryVolumeById(string serverId, string libraryId, string id) {
            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        LibraryVolumes = repo.GetLibraryVolumeById(serverId, libraryId, id)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [GET("")]
        public HttpResponseMessage GetLibraryVolumesForLibrary(string serverId, string libraryId,
            string volumeName = "", string status = "", string owner = "") {

            Result result = null;
            using (var repo = new Repository()) {
                result = new Result {
                    Data = new {
                        LibraryVolumes = repo.GetLibraryVolumesForLibrary(serverId, libraryId, volumeName, status, owner)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
