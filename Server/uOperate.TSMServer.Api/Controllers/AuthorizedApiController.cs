using System.Web;
using System.Web.Http;
using UOperate.TSMServer.Api.Models;
using UOperate.TSMServer.Api.Security;

namespace UOperate.TSMServer.Api.Controllers {
  //  [BasicAuthentication]
    public class AuthorizedApiController : ApiController {
        public User AuthorizedUser { get { return ((UOperateIdentity)HttpContext.Current.User.Identity).User; } }
    }
}
