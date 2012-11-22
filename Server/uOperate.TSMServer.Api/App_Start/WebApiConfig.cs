using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Http;
using Newtonsoft.Json.Converters;
using Newtonsoft.Json.Serialization;
using System.Net.Http.Headers;
using Newtonsoft.Json;
using uOperate.TSMServer.Api.Controllers;
using uOperate.TSMServer.Api.Filters;
using System.Web.Http.Controllers;
using uOperate.TSMServer.Api.Common.Utils;

namespace uOperate.TSMServer.Api {
    public static class WebApiConfig {
        public static void Register(HttpConfiguration config) {

            config.Filters.Add(new ServiceResultExceptionFilter());
            
#if RELEASE
           config.IncludeErrorDetailPolicy = IncludeErrorDetailPolicy.Never;
#endif
            var json = GlobalConfiguration.Configuration.Formatters.JsonFormatter;
            json.SerializerSettings.ContractResolver = new CamelCasePropertyNamesContractResolver();
            // to make sure, that browser request returns json to
            json.SupportedMediaTypes.Add(new MediaTypeHeaderValue("text/html"));
            //json.SerializerSettings.Converters.Add(new StringEnumConverter { CamelCaseText = true });
            //json.SerializerSettings.NullValueHandling = NullValueHandling.Ignore;


            config.Routes.MapHttpRoute(
                   name: "SubRouteLibraryVolumes",
                   routeTemplate: "api/servers/{serverId}/libraries/{libraryId}/libraryvolumes/{id}",
                   defaults: new { id = RouteParameter.Optional, Controller = "LibraryVolumes" }
            );
            
            config.Routes.MapHttpRoute(
                   name: "SubRouteGlobal",
                   routeTemplate: "api/servers/{serverId}/{controller}/{id}",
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
