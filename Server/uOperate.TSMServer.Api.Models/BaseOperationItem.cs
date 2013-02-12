using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public class BaseOperationItem {
        [JsonProperty("runningProcesses")]
        public bool HasRunningProcesses { get; set; }
        public OperationItemType OperationItemType { get; set; }
        public virtual string Name { get; set; }
        public Dictionary<string, string> ItemKeys { get; set; }

        public BaseOperationItem() {
            this.ItemKeys = new Dictionary<string, string>();
        }
    }

    public class BaseOperationItems {
        [JsonProperty("operationItems")]
        public IEnumerable<BaseOperationItem> List;

        public BaseOperationItems() {
            this.List = new List<BaseOperationItem>();
        }
    }
}