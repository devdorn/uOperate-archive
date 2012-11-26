using Newtonsoft.Json;
using System.Collections.Generic;

namespace uOperate.TSMServer.Api.Models {

    public class Server {
        public string ServerName { get; set; }
        public string HostName { get; set; }
        public List<ServerRoles> Roles { get; set; }
        public ServerStatus Status { get; set; }
        public string Version { get; set; }
    }

    public class Servers {
        [JsonProperty("servers")]
        public IEnumerable<Server> ServerList;

        public Servers() {
            this.ServerList = new List<Server>();
        }
    }
}