using Newtonsoft.Json;
using System.Collections.Generic;

namespace uOperate.TSMServer.Api.Models {

    public class Server {
        public string ServerName { get; set; }
        public string HostName { get; set; }
        public List<Enums.ServerRoles> Roles { get; set; }
        public Enums.ServerStatus Status { get; set; }
        public string Version { get; set; }
    }

    public class Servers {
        public Servers() {
            ServerList = new List<Server>();
        }
        [JsonProperty("servers")]
        public List<Server> ServerList { get; set; }
    }
}