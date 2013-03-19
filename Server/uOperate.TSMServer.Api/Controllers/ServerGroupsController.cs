using AttributeRouting;
using AttributeRouting.Web.Http;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Text;
using System.Threading.Tasks;
using System.Web.Http;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Controllers {
    public class ServerGroupsController : AuthorizedApiController {

        public HttpResponseMessage GetListForServer(string serverId) {
            RepositoryResult<ServerGroup> repoResult = null;
            using (var repo = new Repository(serverId)) {
                repoResult = repo.GetServerGroups(DataFilter);
            }

            var result = new ApiResult {
                Data = new { ServerGroups = repoResult.Data },
                ResultStatus = {
                    MaxRecordCount = repoResult.MaxRecordCount,
                    MaxFilteredRecordCount = repoResult.MaxFilteredRecordCount
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        public HttpResponseMessage GetMemberList(string serverId, bool members) {
            if (!members) {
                return GetListForServer(serverId);
            }

            RepositoryResult<GroupMemberName> repoResult = null;
            using (var repo = new Repository(serverId)) {
                repoResult = repo.GetServerGroupMembers();
            }

            var result = new ApiResult {
                Data = new { GroupMemberItems = repoResult.Data },
                ResultStatus = {
                    MaxRecordCount = repoResult.MaxRecordCount,
                    MaxFilteredRecordCount = repoResult.MaxFilteredRecordCount
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }

        [HttpPost]
        public HttpResponseMessage GetUpdateForItems(string serverId, [FromBody]BaseOperationItems operationItems) {
            RepositoryResult<ServerGroup> repoResult = null;
            var inputData = GetTypedBaseoperationItems<ServerGroup>(operationItems.List);

            using (var repo = new Repository(serverId)) {
                repoResult = repo.GetServerGroups(null, inputData);
            }
            var result = new ApiResult {
                Data = new {
                    ServerGroups = repoResult.Data
                }
            };
            return Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
