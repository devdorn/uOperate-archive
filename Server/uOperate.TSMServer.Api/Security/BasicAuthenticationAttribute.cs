using System;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Text;
using System.Web;
using System.Web.Http.Controllers;
using uOperate.TSMServer.Api.Common.Utils;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Security {
    public class BasicAuthenticationAttribute : System.Web.Http.Filters.ActionFilterAttribute {

        private bool AuthorizeRequest(HttpActionContext actionContext) {
            bool authorized;
            string username;

            // do we have a token?
            if (actionContext.Request.Headers.Contains(Constants.TOKEN_HEADER)) {
                var tokenValue = actionContext.Request.Headers.GetValues("TOKEN_HEADER");
                if (tokenValue.Count() == 1) {
                    var value = tokenValue.FirstOrDefault();
                    // Token validation logic here
                    // set authorized variable accordingly
                    // DUMMY!
                    var tmpValue = RSAHelper.Decrypt(value);
                    var token = CommonHelper.XmlToObject<AuthenticationToken>(tmpValue, typeof(AuthenticationToken));
                    if (token.TimeStamp.AddMinutes(5) <= DateTime.Now)
                    {
                        HttpContext.Current.User = new UOperatePrincipal(
                            new UOperateIdentity(
                                new User { CompanyIdentifier = Guid.Parse(value ?? ""), Password = "password", Username = "bdorn" }
                                )
                            );
                        return true;    
                    }
                    return false;
                }
            }

            // do "basic authentication to generate the token
            if (actionContext.Request.Headers.Authorization == null) {
                return false;
            }

            var authToken = actionContext.Request.Headers.Authorization.Parameter;
            var decodedToken = Encoding.UTF8.GetString(Convert.FromBase64String(authToken));

            username = decodedToken.Substring(0, decodedToken.IndexOf(":"));
            var password = decodedToken.Substring(decodedToken.IndexOf(":") + 1);

            // TODO: check User
            User user = null;
            if (username == "bdorn" && password == "password") {
                user = new User { Username = username, Password = password };
            }

            if (user != null) {
                HttpContext.Current.User = new UOperatePrincipal(new UOperateIdentity(user));
                // TODO: token should be something which can be easy deserialized end get enought information
                actionContext.Response.Headers.Add(Constants.TOKEN_HEADER, RSAHelper.Encrypt(CommonHelper.ObjectToXml(new AuthenticationToken())));
                authorized = true;
            } else {
                authorized = false;
            }

            return authorized;
        }

        public override void OnActionExecuting(HttpActionContext actionContext) {
            if (AuthorizeRequest(actionContext)) {
                base.OnActionExecuting(actionContext);
            } else {
                actionContext.Response = new HttpResponseMessage(HttpStatusCode.Unauthorized);
            }
        }
    }
}