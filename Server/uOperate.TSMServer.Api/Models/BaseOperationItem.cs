using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public class BaseOperationItem {
        [JsonProperty("runningProcesses")]
        public bool HasRunningProcesses { get; set; }
        public OperationItemTypes OperationItemType { get; set; }
        [JsonProperty("itemId")]
        public string Id { get; set; }
    }

    public class BaseOperationItems {
        [JsonProperty("operationItems")]
        public IEnumerable<BaseOperationItem> List;

        public BaseOperationItems() {
            this.List = new List<BaseOperationItem>();
        }
    }
}