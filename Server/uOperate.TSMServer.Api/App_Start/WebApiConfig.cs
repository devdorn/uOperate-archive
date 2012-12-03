using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Http;
using Newtonsoft.Json.Converters;
using Newtonsoft.Json.Serialization;
using System.Net.Http.Headers;
using Newtonsoft.Json;
using UOperate.TSMServer.Api.Controllers;
using UOperate.TSMServer.Api.Filters;
using System.Web.Http.Controllers;
using UOperate.TSMServer.Api.Common.Utils;
using UOperate.TSMServer.Api.Handlers;

namespace UOperate.TSMServer.Api {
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
            //json.SerializerSettings.Converters.Add(new StringEnumConverter { CamelCaseText = true });
            //json.SerializerSettings.NullValueHandling = NullValueHandling.Ignore;


            config.Routes.MapHttpRoute(
                   name: "SubRouteLibraryVolumes",
                   routeTemplate: "api/tsmservers/{serverId}/libraries/{libraryId}/libraryvolumes/{id}",
                   defaults: new { id = RouteParameter.Optional, Controller = "LibraryVolumes" }
            );
            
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
