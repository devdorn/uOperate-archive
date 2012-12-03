using System.Web;
using System.Web.Mvc;

// ReSharper disable CheckNamespace
namespace UOperate.TSMServer.Api {
// ReSharper restore CheckNamespace
    public class FilterConfig {
        public static void RegisterGlobalFilters(GlobalFilterCollection filters) {
            filters.Add(new HandleErrorAttribute());
        }
    }
}