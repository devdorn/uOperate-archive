using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Topshelf;

namespace uOperate.TSMServer.Api.WindowsService {
    class Program {
        static void Main(string[] args) {
            // see: http://docs.topshelf-project.com/en/latest/index.html
            HostFactory.Run(x => {
                x.Service<HttpApiService>(s => {
                    s.ConstructUsing(name => new HttpApiService(
                        new Uri("http://localhost:8080")));
                    s.WhenStarted(tc => tc.Start());
                    s.WhenStopped(tc => tc.Stop());
                });
                x.RunAsLocalSystem();
                //x.StartManually();
                x.StartAutomatically();
                x.SetDescription("uOperate Web API Windows service");
                x.SetDisplayName("uOperate.TSMServer.Api");
                x.SetServiceName("uOperate.TSMServer.Api");
            });
        }
    }
}
