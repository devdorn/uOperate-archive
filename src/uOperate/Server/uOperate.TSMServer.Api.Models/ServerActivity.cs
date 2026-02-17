using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public class ServerActivity {
        [JsonProperty("activityId")]
        public string Id { get; set; }
        public string Title { get; set; }
        [JsonProperty("activityDescription")]
        public string Description { get; set; }
        public string StartDate { get; set; }
        public ServerActivityType ServerActivityType { get; set; }
    }
}