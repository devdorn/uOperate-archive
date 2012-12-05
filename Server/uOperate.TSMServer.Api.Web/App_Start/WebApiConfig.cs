using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Http;
using Newtonsoft.Json.Converters;
using Newtonsoft.Json.Serialization;
using System.Net.Http.Headers;
using Newtonsoft.Json;
using uOperate.TSMServer.Api.Web.Controllers;
using uOperate.TSMServer.Api.Web.Filters;
using uOperate.TSMServer.Api.Web.Handlers;
using System.Web.Http.Controllers;
using uOperate.TSMServer.Api.Common.Utils;

namespace uOperate.TSMServer.Api.Web {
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
            
            var json = GlobalConfiguration.Configuration.Formatters.JsonFormatter;
            json.SerializerSettings.ContractResolver = new CamelCasePropertyNamesContractResolver();
            // to make sure, that browser request returns json to
            json.SupportedMediaTypes.Add(new MediaTypeHeaderValue("text/html"));
            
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
    }
}
