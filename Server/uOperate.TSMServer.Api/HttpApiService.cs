using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Web.Http.SelfHost;

namespace uOperate.TSMServer.Api {
    public class HttpApiService {

        private readonly HttpSelfHostServer _server;
        private const string EventSource = "uOperate TSMServer Api";

        public HttpApiService(Uri address) {
            //if (!EventLog.SourceExists(EventSource)) {
            //    EventLog.CreateEventSource(EventSource, "Application");
            //}

            //EventLog.WriteEntry(EventSource,
            //    String.Format("Creating server at {0}",
            //    address.ToString()));

            var config = new HttpSelfHostConfiguration(address);
            // TODO: Test with Certificates!
            //config.ClientCredentialType = 
            //    System.ServiceModel.HttpClientCredentialType.Certificate;
            
            WebApiConfig.Register(config);
            _server = new HttpSelfHostServer(config);
        }

        public void Start() {
            //EventLog.WriteEntry(EventSource, "Opening HttpApiService server.");
            try {
                if (_server != null) {
                   _server.CloseAsync().Wait();
                }
                _server.OpenAsync().Wait();
            } catch (Exception ex) {
                Console.WriteLine("\n\nError: " + ex.GetBaseException().Message);
                Console.WriteLine("\nPress any key to return.");
                Console.ReadLine();
                throw;
            }
        }

        public void Stop() {
            if (_server != null) {
                _server.CloseAsync().Wait();
                _server.Dispose();
            }
        }
    }
}
