using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Http;
using Newtonsoft.Json.Converters;
using Newtonsoft.Json.Serialization;
using System.Net.Http.Headers;
using Newtonsoft.Json;
using uOperate.TSMServer.Api.Controllers;
using uOperate.TSMServer.Api.Common.Filters;

namespace uOperate.TSMServer.Api {
    public static class WebApiConfig {
        public static void Register(HttpConfiguration config) {

            config.Filters.Add(new ServiceResultExceptionFilter());

            var json = GlobalConfiguration.Configuration.Formatters.JsonFormatter;
            json.SerializerSettings.ContractResolver = new CamelCasePropertyNamesContractResolver();
            // to make sure, that browser request returns json to
            json.SupportedMediaTypes.Add(new MediaTypeHeaderValue("text/html"));
            //json.SerializerSettings.Converters.Add(new StringEnumConverter { CamelCaseText = true });
            //json.SerializerSettings.NullValueHandling = NullValueHandling.Ignore;

            config.Routes.MapHttpRoute(
                   name: "Drives",
                   routeTemplate: "api/servers/{serverId}/drives/{param}",
                   defaults: new { controller = "Drives", param = RouteParameter.Optional }
            );

 
            config.Routes.MapHttpRoute(
                name: "ServerSubActions",
                routeTemplate: "api/servers/{action}",
                defaults: new { controller = "servers", action = "GetAllServers" }
            );

            // Routes
            config.Routes.MapHttpRoute(
                name: "DefaultApi",
                routeTemplate: "api/{controller}/{serverId}",
                defaults: new { serverId = RouteParameter.Optional }
            );
        }
    }
}
