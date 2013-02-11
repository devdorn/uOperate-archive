using System.Web;
using System.Web.Http;
using System.Net.Http;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;
using uOperate.TSMServer.Api.Security;

namespace uOperate.TSMServer.Api.Controllers {
  //  [BasicAuthentication]
    public class AuthorizedApiController : ApiController {
        public DataFilter DataFilter { get { return (new DataFilter(Request.GetQueryNameValuePairs())); } }
        public User AuthorizedUser { get { return ((UOperateIdentity)HttpContext.Current.User.Identity).User; } }
    }
}
