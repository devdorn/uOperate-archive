using Newtonsoft.Json;
using System.Collections.Generic;

namespace uOperate.TSMServer.Api.Models {

    public class Server {
        public string ServerName { get; set; }
        public string HostName { get; set; }
        public List<ServerRoles> Roles { get; set; }
        public ServerStatus Status { get; set; }
        public string Version { get; set; }
        [JsonProperty("itemId")]
        public string Id { get; set; }
    }

    public class Servers {
        [JsonProperty("servers")]
        public IEnumerable<Server> List;

        public Servers() {
            this.List = new List<Server>();
        }
    }
}