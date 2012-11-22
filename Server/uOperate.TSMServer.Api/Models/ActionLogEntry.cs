using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public class ActionLogEntry {
        public string ProcessItemTitle { get; set; }
        public string ProcessDescription { get; set; }
        public string ProcessStatusText { get; set; }
        public Enums.ProcessStatus ProcessStatus { get; set; }
        public string ProcessId { get; set; }
        public string RequestId { get; set; }
        [JsonIgnore]
        public Enums.OperationItemType OperationType { get; set; }
        [JsonIgnore]
        public string OperationItemId { get; set; }
    }
}