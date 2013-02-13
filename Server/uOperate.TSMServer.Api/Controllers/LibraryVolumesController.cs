using AttributeRouting;
using AttributeRouting.Web.Http;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Linq.Expressions;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    [RoutePrefix("api/tsmservers/{serverId}/libraries/{libraryId}/libraryvolumes")]
    public class LibraryVolumesController : AuthorizedApiController {

        //[GET("{id}")]
        //public HttpResponseMessage GetLibraryVolumeById(string serverId, string libraryId, string id) {
        //    ApiResult result = null;
        //    using (var repo = new Repository()) {
        //        result = new ApiResult {
        //            Data = new {
        //                LibraryVolumes = repo.GetLibraryVolumeById(serverId, libraryId, id)
        //            }
        //        };
        //    }
        //    return Request.CreateResponse(HttpStatusCode.OK, result);
        //}

        [GET("")]
        // TODO: use new dataFilter and context keys!!
        public HttpResponseMessage GetLibraryVolumesForLibrary(string serverId, string libraryId,
            string volumeName = "", string status = "", string owner = "") {

            ApiResult result = null;
            using (var repo = new Repository()) {
                result = new ApiResult {
                    Data = new {
                        LibraryVolumes = repo.GetLibraryVolumesForLibrary(serverId, libraryId, volumeName, status, owner)
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
