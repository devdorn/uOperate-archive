using System;
using System.IO;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Web;
using System.Web.Http;

namespace uOperate.TSMServer.Api.Web.Controllers {
    public class CertificatesController : ApiController {
        public HttpResponseMessage GetClientCertificate(string id) {
            // DUMMY!!!!
            const string path = @"~/Content/client.p12";
            var result = new HttpResponseMessage(HttpStatusCode.OK);
            var stream = new FileStream(HttpContext.Current.Server.MapPath(path), FileMode.Open, FileAccess.Read);

            result.Content = new StreamContent(stream);
            result.Content.Headers.ContentType = new MediaTypeHeaderValue("application/x-pkcs12");
            result.Content.Headers.ContentDisposition = new ContentDispositionHeaderValue("attachment") {
                FileName = string.Format("client_{0}.p12", Convert.ToInt32(id))
            };

            var uri = Url.Link("DefaultApi", new { controller = "Registration" });
            result.Headers.Location = new Uri(uri);
            return result;
        }
    }
}
