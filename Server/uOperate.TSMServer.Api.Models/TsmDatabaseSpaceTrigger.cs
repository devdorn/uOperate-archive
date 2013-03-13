using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
/*
TABNAME	        COLNAME	 IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
DBSPACETRIGGER	FULLPCT			    SMALLINT	0	0	FALSE	DB Full Percentage                                                              
DBSPACETRIGGER	EXPANSIONPCT		SMALLINT	0	0	FALSE	DB Space Expansion Percentage                                                   
DBSPACETRIGGER	EXPANSION_PREFIX	VARCHAR	    250	0	FALSE	DB Expansion prefix                                                             
DBSPACETRIGGER	MAXIMUM_DB_SIZE		INTEGER	    0	0	FALSE	DB Maximum Size (Megabytes)                                                     
DBSPACETRIGGER	MIRROR PREFIX 1		VARCHAR	    250	0	FALSE	Mirror Prefix 1                                                                 
DBSPACETRIGGER	MIRROR PREFIX 2		VARCHAR	    250	0	FALSE	Mirror Prefix 2                                                                 
DBSPACETRIGGER	CHG_TIME			TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
DBSPACETRIGGER	CHG_ADMIN			VARCHAR 	64	0	FALSE	Last Update by (administrator)  
*/
    [TsmDatabaseTable("DBSPACETRIGGER")]
    public class TsmDatabaseSpaceTrigger : BaseTsmDbSpaceTrigger {
        [TsmFieldContext("MAXIMUM_DB_SIZE")]
        public int MaximumSize { get; set; }

        public TsmDatabaseSpaceTrigger() {
            this.OperationItemType = OperationItemType.TsmDatabaseSpaceTrigger;
        }
    }
}
