using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
SCRIPTS	    NAME	        1	        A	    VARCHAR	30	0	FALSE	Name                                                                            
SCRIPTS	    LINE	        2       	A	    INTEGER	0	0	FALSE	Line Number                                                                     
SCRIPTS	    COMMAND			                    VARCHAR	1500	0	TRUE	Command                                                                         
SCRIPTS	    CHG_TIME		                    TIMESTAMP	0	0	TRUE	Last Update Date/Time                                                           
SCRIPTS	    CHG_ADMIN		                    VARCHAR	30	0	TRUE	Last Update by (administrator)                                                  
     */
    [TsmDatabaseTable("SCRIPTS")]
    public class ServerScript : BaseOperationItem {
        [TsmDatabaseField("NAME", IsPrimaryKey = true)]
        public string ScriptName { get; set; }
        [TsmDatabaseField("LINE", IsPrimaryKey = true)]
        public int LineNumber { get; set; }
        [TsmDatabaseField("COMMAND")]
        public string Command { get; set; }
        [TsmDatabaseField("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmDatabaseField("CHG_TIME")]
        public DateTime LastUpdate { get; set; }

        public ServerScript() {
            this.OperationItemType = OperationItemType.ServerScript;
        }
    }
}