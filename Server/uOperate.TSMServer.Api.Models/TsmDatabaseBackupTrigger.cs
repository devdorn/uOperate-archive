using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	        COLNAME	 IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
DBBACKUPTRIGGER	DEVCLASS			VARCHAR	    31	0	FALSE	Full Device Class                                                               
DBBACKUPTRIGGER	INCRDEVCLASS		VARCHAR	    31	0	FALSE	Incremental Device Class                                                        
DBBACKUPTRIGGER	LOGFULLPCT			SMALLINT	0	0	FALSE	Log Full Percentage                                                             
DBBACKUPTRIGGER	NUMICREMENTAL		SMALLINT	0	0	FALSE	Incrementals Between Fulls                                                      
DBBACKUPTRIGGER	CHG_TIME			TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
DBBACKUPTRIGGER	CHG_ADMIN			VARCHAR	    64	0	FALSE	Last Update by (administrator)                                                  
DBBACKUPTRIGGER	MININTERVAL			SMALLINT	0	0	FALSE	Minimum Backup Interval (minutes)                                               
DBBACKUPTRIGGER	MINLOGFREE			SMALLINT	0	0	FALSE	Minimum Log Percentage Freed                                                    
 */
    [TsmDatabaseTable("DBBACKUPTRIGGER")]
    public class TsmDatabaseBackupTrigger : BaseOperationItem {
        [TsmFieldContext("DEVCLASS")]
        public string Deviceclass { get; set; }
        [TsmFieldContext("INCRDEVCLASS")]
        public string IncrementalDeviceclass { get; set; }
        [TsmFieldContext("LOGFULLPCT")]
        public int LogFullPct { get; set; }
        [TsmFieldContext("NUMICREMENTAL")]
        public int NumIncremental { get; set; }
        [TsmFieldContext("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("CHG_TIME")]
        public DateTime LastUpdate { get; set; }
        [TsmFieldContext("MININTERVAL")]
        public int MinInterval { get; set; }
        [TsmFieldContext("MINLOGFREE")]
        public int MinLogFree { get; set; }

        public TsmDatabaseBackupTrigger() {
            this.OperationItemType = OperationItemType.TsmDatabaseBackupTrigger;
        }
    }
}
