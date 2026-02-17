using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api {

    public class ApiResult {
        [JsonProperty(Order = 1, PropertyName = "status")]
        public ResultStatus ResultStatus = new ResultStatus();
        [JsonProperty(Order = 2)]
        public object Data;

        public ApiResult() {}

        public ApiResult(string message) {
            ResultStatus.Message = message;
        }

        public ApiResult(ResultStatusCodes code, string message) {
            ResultStatus.Code = code;
            ResultStatus.Message = message;
        }

        public ApiResult(ResultStatusCodes code, object data) {
            ResultStatus.Code = code;
            Data = data;
        }

        public ApiResult(ResultStatusCodes code, string message, object data) {
            ResultStatus.Code = code;
            ResultStatus.Message = message;
            Data = data;
            
        }
        public ApiResult(ResultStatusCodes code, string message, object data, int maxRecordCount) {
            ResultStatus.Code = code;
            ResultStatus.Message = message;
            ResultStatus.MaxRecordCount = maxRecordCount;
            Data = data;
        }

    }

    public enum ResultStatusCodes {
        Error = 0,
        Ok = 1,
        // TBD
    }

    public class ResultStatus {
        public ResultStatusCodes Code;
        public string Message = string.Empty;
        public int MaxRecordCount;
        public int MaxFilteredRecordCount;

        public ResultStatus() {
            this.Code = ResultStatusCodes.Ok;
        }
    }
}
