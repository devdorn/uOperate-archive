using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Common.Services {

    public class Result {
        [JsonProperty(Order = 1, PropertyName = "status")]
        public Status ResultStatus = new Status();
        //[JsonProperty(Order = 2, PropertyName = "meta")]
        //public Meta MetaInformation;
        [JsonProperty(Order = 3)]
        public object Data;

        public Result() {}

        public Result(string message) {
            ResultStatus.Message = message;
        }

        public Result(ResultStatusCodes code, string message) {
            ResultStatus.Code = code;
            ResultStatus.Message = message;
        }

        public Result(ResultStatusCodes code, object data) {
            ResultStatus.Code = code;
            Data = data;
        }

        public Result(ResultStatusCodes code, string message, object data) {
            ResultStatus.Code = code;
            ResultStatus.Message = message;
            Data = data;
        }
    }

    public enum ResultStatusCodes {
        Error = 0,
        Ok = 1,
        // TBD
    }

    public class Status {
        public ResultStatusCodes Code;
        public string Message = string.Empty;

        public Status() {
            this.Code = ResultStatusCodes.Ok;
        }
    }

    // TODO: do we need this?
    public class Meta { }
}
