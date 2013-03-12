using Newtonsoft.Json.Serialization;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http.Headers;
using System.Text;
using System.Threading.Tasks;
using System.Web.Http;
using uOperate.TSMServer.Api.Filters;
using uOperate.TSMServer.Api.Handlers;
using AttributeRouting.Web.Http;

namespace uOperate.TSMServer.Api.Configuration {
    public static class ApiConfig {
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
            
            // we need a special conveerter because the current 
            // version of JSON converts keys in dictionaries camelCase also. We don't want that
            json.SerializerSettings.Converters.Add(new DictionaryKeysAreNotPropertyNamesJsonConverter());
            
            // default handling of properties > camelCase
            json.SerializerSettings.ContractResolver = new CamelCasePropertyNamesContractResolver();
            
            // to make sure, that browser request returns json to
            json.SupportedMediaTypes.Add(new MediaTypeHeaderValue("text/html"));

            // Routes
            if (config is System.Web.Http.SelfHost.HttpSelfHostConfiguration) {
                AttributeRouting.RegisterRoutes((System.Web.Http.SelfHost.HttpSelfHostConfiguration)config);
            } else {
                AttributeRoutingHttp.RegisterRoutes(config);
            }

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
