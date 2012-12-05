using System;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Text;
using System.Web;
using System.Web.Http.Controllers;
using System.Web.Http.Filters;
using uOperate.TSMServer.Api.Common.Utils;
using uOperate.TSMServer.Api.Models;
using uOperate.TSMServer.Api.Security;

namespace uOperate.TSMServer.Api.Web.Filters {
    public class BasicAuthenticationAttribute : ActionFilterAttribute {

        private bool AuthorizeRequest(HttpActionContext actionContext) {
            bool authorized;
            string username;

            // do we have a token?
            if (actionContext.Request.Headers.Contains(Constants.TOKEN_HEADER)) {
                var tokenValue = actionContext.Request.Headers.GetValues(Constants.TOKEN_HEADER);
                if (tokenValue.Count() == 1) {
                    var encryptedToken = tokenValue.FirstOrDefault();
                    // Token validation logic here

                    // DUMMY!
                    var decryptedToken = RSAHelper.Decrypt(encryptedToken);
                    var token = CommonHelper.JSonToObject<AuthenticationToken>(decryptedToken);
                    if (token.UserName == HttpContext.Current.User.Identity.Name) {
                        HttpContext.Current.User = new UOperatePrincipal(
                            new UOperateIdentity(
                                new User { Password = "password", Username = decryptedToken }
                                )
                            );
                        HttpContext.Current.Response.AddHeader(Constants.TOKEN_HEADER, token.UserName);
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

                // TODO: Token is to big. 117 bytes at most!
                var token = new AuthenticationToken(user.Username);
                var encryptedToken = RSAHelper.Encrypt(token.ToString());
                HttpContext.Current.Response.AddHeader(Constants.TOKEN_HEADER, encryptedToken);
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
                var response = new HttpResponseMessage(HttpStatusCode.Unauthorized);
                response.Headers.Add("WWW-Authenticate", "Basic");
                actionContext.Response = response;
            }
            LogCertRequest(HttpContext.Current.Request);
        }

        private void LogCertRequest(HttpRequest request) {

            if (request.ClientCertificate.IsPresent == false) {
                WebApiApplication.Log.Info("No Certificate!");
            } else {
                WebApiApplication.Log.Info(string.Format("Issure{0}", request.ClientCertificate.Issuer));
                WebApiApplication.Log.Info(string.Format("Issure{0}", request.ClientCertificate.Issuer));
                WebApiApplication.Log.Info(string.Format("Subject{0}", request.ClientCertificate.Subject));
                WebApiApplication.Log.Info(string.Format("SerialNumber{0}", request.ClientCertificate.SerialNumber));
            }
        }
    }
}