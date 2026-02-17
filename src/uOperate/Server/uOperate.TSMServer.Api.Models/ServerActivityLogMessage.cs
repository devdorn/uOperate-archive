using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    public class ServerActivityLogMessage {
        [JsonProperty("messageId")]
        public string Id { get; set; }
        public string Message { get; set; }
        public string StartDate { get; set; }
        //I, W, E, S or D
        public string Severity { get; set; }
    }
}
