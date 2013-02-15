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
    public class LibraryVolumesController : AuthorizedApiController {
        public HttpResponseMessage GetLibraryVolumesForServer(string serverId) {
            ApiResult result = null;

            using (var repo = new Repository()) {
                RepositoryResult<LibraryVolume> repoResult = repo.GetLibraryVolumesForLibrary(serverId, DataFilter);

                result = new ApiResult {
                    Data = new {
                        LibraryVolumes = repoResult.Data
                    },
                    ResultStatus = new ResultStatus {
                        MaxRecordCount = repoResult.MaxRecordCount,
                        MaxFilteredRecordCount = repoResult.MaxFilteredRecordCount
                    }
                };
            }
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
