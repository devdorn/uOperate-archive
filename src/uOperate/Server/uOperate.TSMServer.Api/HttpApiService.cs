using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Web.Http.SelfHost;
using uOperate.TSMServer.Api.Configuration;

namespace uOperate.TSMServer.Api {
    public class HttpApiService {

        private readonly HttpSelfHostServer server;
        private const string EventSource = "uOperate TSMServer Api";

        public HttpApiService(Uri address) {
            //if (!EventLog.SourceExists(EventSource)) {
            //    EventLog.CreateEventSource(EventSource, "Application");
            //}

            //EventLog.WriteEntry(EventSource,
            //    String.Format("Creating server at {0}",
            //    address.ToString()));

            var config = new UOperateHttpSelfHostingConfiguration(address);
            // TODO: Test with Certificates!
            // http://pfelix.wordpress.com/2012/02/26/enabling-https-with-self-hosted-asp-net-web-api/
            //config.ClientCredentialType = 
            //    System.ServiceModel.HttpClientCredentialType.Certificate;
            
            ApiConfig.Register(config);
            server = new HttpSelfHostServer(config);
        }

        public void Start() {
            //EventLog.WriteEntry(EventSource, "Opening HttpApiService server.");
            try {
                if (server != null) {
                   server.CloseAsync().Wait();
                }
                server.OpenAsync().Wait();
            } catch (Exception ex) {
                Console.WriteLine("\n\nError: " + ex.GetBaseException().Message);
                Console.WriteLine("\nPress any key to return.");
                Console.ReadLine();
                throw;
            }
        }

        public void Stop() {
            if (server != null) {
                server.CloseAsync().Wait();
                server.Dispose();
            }
        }
    }
}
