using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public class Capability {
        [JsonProperty("id")]
        public int Identifier { get; set; }

        public Capability(int identifier) {
            this.Identifier = identifier;
        }
    }
}