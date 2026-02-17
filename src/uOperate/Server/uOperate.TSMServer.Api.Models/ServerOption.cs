using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
/*
TABNAME	    COLNAME	 IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
OPTIONS	    OPTION_NAME			        VARCHAR	40	0	FALSE	Server Option                                                                   
OPTIONS	    OPTION_VALUE		    	VARCHAR	500	0	FALSE	Option Setting                                                                  
*/
    [TsmDatabaseTable("OPTIONS")]
    public class ServerOption : BaseOperationItem {
        [TsmFieldContext("OPTION_NAME", IsPrimaryKey = true)]
        public string OptionName { get; set; }
        [TsmFieldContext("OPTION_VALUE")]
        public string OptionValue { get; set; }

        public ServerOption() {
            this.OperationItemType = OperationItemType.ServerOption;
        }
    }
}
