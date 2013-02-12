using Newtonsoft.Json;
using System.Collections.Generic;

namespace uOperate.TSMServer.Api.Models {
    public class TsmServer {
        public string ServerName { get; set; }
        public string HostName { get; set; }
        public List<TsmServerRole> Roles { get; set; }
        public TsmServerStatus Status { get; set; }
        public string Version { get; set; }
        [JsonProperty("serverId")]
        public string Id { get; set; }
    }

    public class TsmServers {
        [JsonProperty("tsmservers")]
        public IEnumerable<TsmServer> List;

        public TsmServers() {
            this.List = new List<TsmServer>();
        }
    }
}