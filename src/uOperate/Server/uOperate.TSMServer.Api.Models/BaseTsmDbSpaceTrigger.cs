using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    
    public class BaseTsmDbSpaceTrigger : BaseOperationItem {
        [TsmFieldContext("FULLPCT")]
        public int FullPercentage { get; set; }
        [TsmFieldContext("EXPANSIONPCT")]
        public int ExpansionPercentage { get; set; }
        [TsmFieldContext("EXPANSION_PREFIX")]
        public string ExpansionPrefix { get; set; }
        [TsmFieldContext("\"MIRROR PREFIX 1\"")]
        public string MirrorPrefix1 { get; set; }
        [TsmFieldContext("\"MIRROR PREFIX 2\"")]
        public string MirrorPrefix2 { get; set; }
        [TsmFieldContext("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("CHG_TIME")]
        public DateTime LastUpdate { get; set; }
    }
}
