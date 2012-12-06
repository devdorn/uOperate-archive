using System;
using System.Collections.Generic;
using System.Linq;
using System.ServiceModel.Channels;
using System.Text;
using System.Threading.Tasks;
using System.Web.Http.SelfHost;
using System.Web.Http.SelfHost.Channels;

namespace uOperate.TSMServer.Api {
    public class UOperateHttpSelfHostingConfiguration : HttpSelfHostConfiguration {
        public UOperateHttpSelfHostingConfiguration(string baseAddress) : base(baseAddress) { }
        public UOperateHttpSelfHostingConfiguration(Uri baseAddress) : base(baseAddress) { }
        
        protected override BindingParameterCollection OnConfigureBinding(HttpBinding httpBinding) {
            // for SSL!!
            // httpBinding.Security.Mode = HttpBindingSecurityMode.Transport;
            return base.OnConfigureBinding(httpBinding);
        }
    }
}
