using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public class BaseOperationItem {
        [JsonProperty("runningProcesses")]
        public bool HasRunningProcesses { get; set; }
    }
}