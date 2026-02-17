using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Threading;
using System.Threading.Tasks;
using System.Web;
using uOperate.TSMServer.Api.Common;

namespace uOperate.TSMServer.Api.Handlers {

    /*
        TODO: handle headers:
     *  User-Agent = uOperate/1.0 (?)
        X-uOperate-AccessToken = 11/29/12, 1:46 PM 
        X-uOperate-AppVersion = 1.0 
        X-uOperate-SystemVersion = 6.0 
     *  X-uOperate-ClientIdentifier = ??
    */
    public class SessionMessageHandler : DelegatingHandler {
        protected async override Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, System.Threading.CancellationToken cancellationToken) {
            Logging.Log.Info("");
            SetLanguage(request);
            var response = await base.SendAsync(request, cancellationToken);
            return response;
        }

        private void SetLanguage(HttpRequestMessage requestMessage) {
            var langHeader = requestMessage.Headers.AcceptLanguage.First();
            string userLang = null;
            if (langHeader != null) {
                userLang = langHeader.Value;
            }

            CultureInfo cultureInfo;
            try {
                cultureInfo = new CultureInfo(userLang);
            } catch (CultureNotFoundException cnf) {
                Logging.Log.Error("Language Exception. System changed language to default 'en'.", cnf);
                cultureInfo = new CultureInfo("en");
            }

            Thread.CurrentThread.CurrentUICulture = cultureInfo;
            Logging.Log.InfoFormat("set language to: {0}", cultureInfo.DisplayName);
        }
    }
}