using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	        COLNAME	        IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
STGSPACETRIGGER	FULLPCT	        1	A	SMALLINT	0	0	FALSE	STGPOOL Full Percentage                                                         
STGSPACETRIGGER	EXPANSIONPCT			SMALLINT	0	0	FALSE	STGPOOL Expansion Percentage                                                    
STGSPACETRIGGER	EXPANSION_PREFIX		VARCHAR	250	0	FALSE	STGPOOL Expansion prefix                                                        
STGSPACETRIGGER	STGPOOL			        VARCHAR	30	0	FALSE	STGPOOL                                                                         
STGSPACETRIGGER	CHG_TIME			    TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
STGSPACETRIGGER	CHG_ADMIN			    VARCHAR	64	0	FALSE	Last Update by (administrator)                                                  
 */

    [TsmDatabaseTable("STGSPACETRIGGER")]
    public class StoragePoolSpaceTrigger : BaseOperationItem {
        [TsmFieldContext("FULLPCT", IsPrimaryKey = true)]
        public int FullPercentage { get; set; }
        [TsmFieldContext("EXPANSIONPCT")]
        public int ExpansionPercentage { get; set; }
        [TsmFieldContext("EXPANSION_PREFIX")]
        public string ExpansionPrefix { get; set; }
        [TsmFieldContext("STGPOOL")]
        public string StoragePoolName { get; set; }
        [TsmFieldContext("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("CHG_TIME")]
        public DateTime LastUpdate { get; set; }

        [TsmFieldContext("(select RECLAMATIONTYPE from STGPOOLS where STGPOOL_NAME=STGSPACETRIGGER.STGPOOL) as RECLAMATIONTYPE")]
        public string ReclamationType { get; set; }
       
        [TsmFieldContext("(select DEVCLASS from STGPOOLS where STGPOOL_NAME=STGSPACETRIGGER.STGPOOL) as DEVCLASS")]
        public string DeviceClassName { get; set; }

        public StoragePoolSpaceTrigger() {
            this.OperationItemType = OperationItemType.StoragePoolSpaceTrigger;
        }
    }
}
