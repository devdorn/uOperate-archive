using Newtonsoft.Json.Serialization;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http.Headers;
using System.Text;
using System.Threading.Tasks;
using System.Web.Http;
using uOperate.TSMServer.Api.Web.Filters;
using uOperate.TSMServer.Api.Web.Handlers;
using AttributeRouting.Web.Http;
using AttributeRouting.Web.Http.SelfHost;

namespace uOperate.TSMServer.Api {
    public static class WebApiConfig {
        public static void Register(HttpConfiguration config) {

            // logs request and response if log4net is debug enabled
            config.MessageHandlers.Add(new RequestLogingMessageHandler());
            // handles session dependend data (like header values,...)
            config.MessageHandlers.Add(new SessionMessageHandler());
            // logs "global" exceptions
            config.MessageHandlers.Add(new ExceptionErrorHandler());

            // logs Action dependend exceptions
            config.Filters.Add(new ServiceResultExceptionFilter());

            var json = config.Formatters.JsonFormatter;
            json.SerializerSettings.ContractResolver = new CamelCasePropertyNamesContractResolver();
            // to make sure, that browser request returns json to
            json.SupportedMediaTypes.Add(new MediaTypeHeaderValue("text/html"));

            RegisterRoutes(config.Routes);

            config.Routes.MapHttpRoute(
                   name: "SubRouteGlobal",
                   routeTemplate: "api/tsmservers/{serverId}/{controller}/{id}",
                   defaults: new { id = RouteParameter.Optional }
            );

            config.Routes.MapHttpRoute(
                name: "DefaultApi",
                routeTemplate: "api/{controller}/{serverId}",
                defaults: new { serverId = RouteParameter.Optional }
            );
        }

        private static void RegisterRoutes(HttpRouteCollection routes) {
            // See http://github.com/mccalltd/AttributeRouting/wiki for more options.
            // To debug routes locally using the built in ASP.NET development server, go to /routes.axd
            routes.MapHttpAttributeRoutes();
        }
    }
}
