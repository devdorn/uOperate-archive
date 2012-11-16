using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using uOperate.TSMServer.Api.Common.Services;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class LibraryVolumesController : AuthorizedApiController {

        public HttpResponseMessage GetLibraryVolumeById(string serverId, string libraryId, string id) {
            var result = new Result {
                Data = new {
                    LibraryVolumes = DemoData.GetLibraryVolumesForLibrary(serverId, libraryId)
                    .Find(l => l.VolumeName.Equals(id, StringComparison.CurrentCultureIgnoreCase))
                }
            };

            return Request.CreateResponse(HttpStatusCode.OK, result); ;
        }

        public HttpResponseMessage GetLibraryVolumesForLibrary(string serverId, string libraryId) {
            var result = new Result {
                Data = new {
                    LibraryVolumes = DemoData.GetLibraryVolumesForLibrary(serverId, libraryId)
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);;
        }
    }
}
