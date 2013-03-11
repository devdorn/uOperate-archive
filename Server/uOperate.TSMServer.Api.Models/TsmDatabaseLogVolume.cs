using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
LOGVOLUMES	COPY1_NAME			    VARCHAR	1025	0	FALSE	Volume Name (Copy 1)                                                            
LOGVOLUMES	COPY1_STATUS			VARCHAR	20	0	TRUE	Copy Status                                                                     
LOGVOLUMES	COPY2_NAME			    VARCHAR	1025	0	TRUE	Volume Name (Copy 2)                                                            
LOGVOLUMES	COPY2_STATUS			VARCHAR	20	0	TRUE	Copy Status                                                                     
LOGVOLUMES	COPY3_NAME			    VARCHAR	1025	0	TRUE	Volume Name (Copy 3)                                                            
LOGVOLUMES	COPY3_STATUS			VARCHAR	20	0	TRUE	Copy Status                                                                     
LOGVOLUMES	AVAIL_SPACE_MB			INTEGER	0	0	FALSE	Available Space (MB)                                                            
LOGVOLUMES	ALLOC_SPACE_MB			INTEGER	0	0	FALSE	Allocated Space (MB)                                                            
LOGVOLUMES	FREE_SPACE_MB			INTEGER	0	0	FALSE	Free Space (MB)                                                                 
*/
    [TsmDatabaseTable("LOGVOLUMES")]
    public class TsmDatabaseLogVolume : BaseOperationItem {
        [TsmFieldContext("COPY1_NAME")]
        public string Cpy1Name { get; set; }
        [TsmFieldContext("COPY1_STATUS")]
        public string Cpy1Status { get; set; }
        [TsmFieldContext("COPY2_NAME")]
        public string Cpy2Name { get; set; }
        [TsmFieldContext("COPY2_STATUS")]
        public string Cpy2Status { get; set; }
        [TsmFieldContext("COPY3_NAME")]
        public string Cpy3Name { get; set; }
        [TsmFieldContext("COPY3_STATUS")]
        public string Cpy3Status { get; set; }
        [TsmFieldContext("AVAIL_SPACE_MB")]
        public int AvailableSpace { get; set; }
        [TsmFieldContext("ALLOC_SPACE_MB")]
        public int AllocatedSpace { get; set; }
        [TsmFieldContext("FREE_SPACE_MB")]
        public int FreeSpace { get; set; }

        public TsmDatabaseLogVolume() {
            this.OperationItemType = OperationItemType.TsmDatabaseLogVolume;
        }
    }
}
