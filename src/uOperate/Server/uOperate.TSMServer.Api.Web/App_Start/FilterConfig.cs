using System.Web;
using System.Web.Mvc;

// ReSharper disable CheckNamespace
namespace uOperate.TSMServer.Api.Web {
// ReSharper restore CheckNamespace
    public class FilterConfig {
        public static void RegisterGlobalFilters(GlobalFilterCollection filters) {
            filters.Add(new HandleErrorAttribute());
        }
    }
}