using System.Web;
using System.Web.Http;
using uOperate.TSMServer.Api.Models;
using uOperate.TSMServer.Api.Security;

namespace uOperate.TSMServer.Api.Web.Controllers {
  //  [BasicAuthentication]
    public class AuthorizedApiController : ApiController {
        public User AuthorizedUser { get { return ((UOperateIdentity)HttpContext.Current.User.Identity).User; } }
    }
}
