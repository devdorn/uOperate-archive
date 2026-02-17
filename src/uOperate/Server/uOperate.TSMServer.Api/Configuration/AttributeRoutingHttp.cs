using System.Web.Http;
using AttributeRouting.Web.Http.WebHost;
using System.Reflection;

namespace uOperate.TSMServer.Api.Configuration {
    public static class AttributeRoutingHttp {
        public static void RegisterRoutes(HttpConfiguration config) {
            // See http://github.com/mccalltd/AttributeRouting/wiki for more options.
            // To debug routes locally using the built in ASP.NET development server, go to /routes.axd
            config.Routes.MapHttpAttributeRoutes();
        }
    }
}