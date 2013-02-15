using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Data {
    public class RepositoryResult<T> {
        public List<T> Data { get; set; }
        public int MaxRecordCount { get; set; }
        public int MaxFilteredRecordCount { get; set; }
    }
}
