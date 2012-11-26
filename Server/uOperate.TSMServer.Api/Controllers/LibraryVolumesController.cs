using System;
using System.Collections.Generic;
using System.Linq;
using System.Linq.Expressions;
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
                    .FirstOrDefault(l => l.VolumeName.Equals(id, StringComparison.CurrentCultureIgnoreCase))
                }
            };

            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetLibraryVolumesForLibrary(string serverId, string libraryId,
            string volumeName="", string status="", string owner="") {
            
            var data = DemoData.GetLibraryVolumesForLibrary(serverId, libraryId);

            if (!string.IsNullOrWhiteSpace(volumeName)) {
                data = data.Where(lv => lv.VolumeName.Contains(volumeName));
            }

            if (!string.IsNullOrWhiteSpace(status)) {
                data = data.Where(lv => lv.Status.Equals(status, StringComparison.CurrentCultureIgnoreCase));
            }

            if (!string.IsNullOrWhiteSpace(owner)) {
                data = data.Where(lv => lv.Owner.Equals(owner, StringComparison.CurrentCultureIgnoreCase));
            }

            var result = new Result {
                Data = new {
                    LibraryVolumes = data
                }
            };
         
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
