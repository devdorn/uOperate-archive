using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	        COLNAME	 IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
LOGSPACETRIGGER	FULLPCT			    SMALLINT	0	0	FALSE	LOG Full Percentage                                                             
LOGSPACETRIGGER	EXPANSIONPCT		SMALLINT	0	0	FALSE	LOG Space Expansion Percentage                                                  
LOGSPACETRIGGER	EXPANSION_PREFIX	VARCHAR	    250	0	FALSE	LOG Expansion prefix                                                            
LOGSPACETRIGGER	MAXIMUM_LOG_SIZE	INTEGER	    0	0	FALSE	LOG Maximum Size (Megabytes)                                                    
LOGSPACETRIGGER	MIRROR PREFIX 1		VARCHAR	    250	0	FALSE	Mirror Prefix 1                                                                 
LOGSPACETRIGGER	MIRROR PREFIX 2		VARCHAR	    250	0	FALSE	Mirror Prefix 2                                                                 
LOGSPACETRIGGER	CHG_TIME			TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
LOGSPACETRIGGER	CHG_ADMIN			VARCHAR 	64	0	FALSE	Last Update by (administrator)                                                  
     */
    [TsmDatabaseTable("LOGSPACETRIGGER")]
    public class TsmDatabaseLogSpaceTrigger : BaseTsmDbSpaceTrigger {
        [TsmFieldContext("MAXIMUM_LOG_SIZE")]
        public int MaximumSize { get; set; }

        public TsmDatabaseLogSpaceTrigger() {
            this.OperationItemType = OperationItemType.TsmDatabaseLogSpaceTrigger;
        }
    }
}
