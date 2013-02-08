using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
CLIENTOPTS	OPTIONSET_NAME	1	    A	    VARCHAR	65	0	FALSE	Optionset                                                                       
CLIENTOPTS	OPTION_NAME	    2	    A	    VARCHAR	65	0	FALSE	Option                                                                          
CLIENTOPTS	SEQNUMBER	    3	    A	    INTEGER	0	0	FALSE	Sequence number                                                                 
CLIENTOPTS	OPTION_VALUE			        VARCHAR	1025	0	FALSE	Option Value                                                                    
CLIENTOPTS	FORCE			                VARCHAR	3	0	FALSE	Use Option Set Value (FORCE)                                                    
CLIENTOPTS	OBSOLETE			            ENUMERATED(YESNO_TYPE)	9	0	FALSE	Obsolete                                                                        
CLIENTOPTS	WHEN_OBSOLETE			        VARCHAR	10	0	FALSE	When Obsolete?                                                                  
    */
    [TsmDatabaseTable("CLIENTOPTS")]
    public class ClientOptionSet : BaseOperationItem {
        [TsmDatabaseField("OPTIONSET_NAME", IsPrimaryKey = true)]
        public string OptionSetName { get; set; }
        [TsmDatabaseField("OPTION_NAME", IsPrimaryKey = true)]
        public string OptionName { get; set; }
        [TsmDatabaseField("SEQNUMBER", IsPrimaryKey = true)]
        public int SequenceNumber { get; set; }
        [TsmDatabaseField("OPTION_VALUE")]
        public string OptionValue { get; set; }
        [TsmDatabaseField("FORCE")]
        public string Force { get; set; }
        [TsmDatabaseField("OBSOLETE")]
        public string Obsolete { get; set; }
        [TsmDatabaseField("WHEN_OBSOLETE")]
        public string WhenObsolete { get; set; }

        public ClientOptionSet() {
            this.OperationItemType = OperationItemType.ClientOptionSet;
        }
    }
}