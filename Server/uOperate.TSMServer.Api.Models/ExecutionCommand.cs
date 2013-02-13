using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public class ExecutionCommand {
        public string ServerId { get; set; }
        public string Command { get; set; }
        public string Result { get; set; }
    }
}