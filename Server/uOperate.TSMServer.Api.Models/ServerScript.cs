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
    [TsmDatabaseTableName("SCRIPTS")]
    public class ServerScript : BaseOperationItem {
        [TsmDatabaseField("NAME", IsPrimaryKey = true)]
        public string ScriptName { get; set; }
        [TsmDatabaseField("LINE", IsPrimaryKey = true)]
        public int LineNumber { get; set; }
        public string Command { get; set; }
        public string LastUpdateBy { get; set; }
        public DateTime LastUpdate { get; set; }

        // TODO: what exactly is the id? 
        public string ItemId {
            get {
                return "TOBEDEFINED!!!";
            }
        }
    }
}