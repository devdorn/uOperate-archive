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
 
SCRIPT_NAMES	NAME	       1	A	VARCHAR	30	0	FALSE	Name                                                                            
SCRIPT_NAMES	DESCRIPTION			    VARCHAR	255	0	TRUE	Description                                                                     
SCRIPT_NAMES	CHG_TIME			    TIMESTAMP	0	0	TRUE	Last Update Date/Time                                                           
SCRIPT_NAMES	CHG_ADMIN			    VARCHAR	30	0	TRUE	Last Update by (administrator)                                                  
SCRIPT_NAMES	PROFILE			        VARCHAR	500	0	TRUE	Managing profile                                                                

     */
    [TsmDatabaseTable("SCRIPT_NAMES")]
    public class ServerScript : BaseOperationItem {
        [TsmFieldContext("NAME", IsPrimaryKey = true)]
        public string ScriptName { get; set; }
        [TsmFieldContext("DESCRIPTION")]
        public string ScriptDescription { get; set; }
        [TsmFieldContext("PROFILE")]
        public string Profile { get; set; }
        [TsmFieldContext("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("CHG_TIME")]
        public DateTime LastUpdate { get; set; }

        public List<ServerScriptCommand> ServerScriptCommands { get; set; }

        public ServerScript() {
            this.OperationItemType = OperationItemType.ServerScript;
        }
    }

    [TsmDatabaseTable("SCRIPTS")]
    public class ServerScriptCommand : BaseOperationItem {
        [TsmFieldContext("NAME", IsPrimaryKey = true)]
        public string ScriptName { get; set; }
        [TsmFieldContext("LINE", IsPrimaryKey = true)]
        public int LineNumber { get; set; }
        [TsmFieldContext("COMMAND")]
        public string Command { get; set; }
        [TsmFieldContext("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("CHG_TIME")]
        public DateTime LastUpdate { get; set; }

        public ServerScriptCommand() {
            this.OperationItemType = OperationItemType.ServerScriptCommand;
        }
    }
}