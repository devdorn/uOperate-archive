
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Configuration {
    public class WindowsServiceConfigurationElement : ConfigurationElement {

        [ConfigurationProperty("httpEndPoint", DefaultValue = "http://localhost")]
        public string HttpEndPoint {
            get { return (string)this["httpEndPoint"]; }
            set { this["httpEndPoint"] = value; }
        }
    }
}
