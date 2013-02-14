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
        [GET("")]
        public HttpResponseMessage GetLibraryVolumesForLibrary(string serverId, string libraryId) {
            ApiResult result = null;

            using (var repo = new Repository()) {
                RepositoryResult<LibraryVolume> reproResult = repo.GetLibraryVolumesForLibrary(serverId, libraryId, DataFilter);

                result = new ApiResult {
                    Data = new {
                        LibraryVolumes = reproResult.Data
                    },
                    ResultStatus = new ResultStatus {
                        MaxRecordCount = reproResult.MaxRecordCount
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
