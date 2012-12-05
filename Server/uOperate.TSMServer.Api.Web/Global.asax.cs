using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Http;
using System.Web.Mvc;
using System.Web.Optimization;
using System.Web.Routing;
using System.Globalization;
using System.Threading;
using uOperate.TSMServer.Api.Common;

namespace uOperate.TSMServer.Api.Web {
    // Note: For instructions on enabling IIS6 or IIS7 classic mode, 
    // visit http://go.microsoft.com/?LinkId=9394801

    public class WebApiApplication : System.Web.HttpApplication {

        public WebApiApplication() {
            BeginRequest += OnBeginRequest;
        }

        protected void OnBeginRequest(object sender, EventArgs e) {
            if (Request.UserLanguages != null && Request.UserLanguages.Any()) {
                CultureInfo cultureInfo;
                try {
                    cultureInfo = new CultureInfo(Request.UserLanguages[0]);
                } catch (CultureNotFoundException cnf) {
                    Logging.Log.Error("Language Exception. System changed language to default 'en'.", cnf);
                    cultureInfo = new CultureInfo("en");
                }
                Thread.CurrentThread.CurrentUICulture = cultureInfo;
            }
        }

        protected void Application_Start() {
            AreaRegistration.RegisterAllAreas();

            // Default WebApi
            WebApiConfig.Register(GlobalConfiguration.Configuration);
            // MVC
            FilterConfig.RegisterGlobalFilters(GlobalFilters.Filters);
            RouteConfig.RegisterRoutes(RouteTable.Routes);
            BundleConfig.RegisterBundles(BundleTable.Bundles);
        }

        protected void Application_Error() {
            var exception = Server.GetLastError();
            Logging.Log.Error(null, exception);
        }
    }
}