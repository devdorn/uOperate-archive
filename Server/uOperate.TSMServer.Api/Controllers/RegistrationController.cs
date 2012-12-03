using System;
using System.Net;
using System.Net.Http;
using System.Web.Http;

namespace uOperate.TSMServer.Api.Controllers
{
    public class RegistrationController : ApiController
    {
        public HttpResponseMessage GetRegistrationDummy() {
            
            var response = Request.CreateResponse(HttpStatusCode.OK, new {Registration = "OK"});
            var uri = Url.Link("DefaultApi", new { controller = "Registration" });
            response.Headers.Location = new Uri(uri);

            return response;
        }
    }
}
