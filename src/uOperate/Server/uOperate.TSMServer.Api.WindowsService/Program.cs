using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Topshelf;
using uOperate.TSMServer.Api.Configuration;

namespace uOperate.TSMServer.Api.WindowsService {
    class Program {
        static void Main(string[] args) {
            var config = UOperateConfigurationSection.Open();
            var url = config.ServiceConfig.HttpEndPoint;

            // see: http://docs.topshelf-project.com/en/latest/index.html
            HostFactory.Run(x => {
                x.Service<HttpApiService>(s => {
                    s.ConstructUsing(name => new HttpApiService(
                        new Uri(url)));
                    s.WhenStarted(tc => tc.Start());
                    s.WhenStopped(tc => tc.Stop());
                });
                x.RunAsLocalSystem();
                x.StartManually();
                x.SetDescription("uOperate Web API Windows service");
                x.SetDisplayName("uOperate TSMServer Api");
                x.SetServiceName("uOperate.TSMServer.Api");
            });
        }
    }
}
