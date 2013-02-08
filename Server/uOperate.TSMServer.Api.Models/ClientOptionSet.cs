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
    [TsmDatabaseTableName("CLIENTOPTS")]
    public class ClientOptionSet : BaseOperationItem {
        [TsmDatabaseField("OPTIONSET_NAME", IsPrimaryKey = true)]
        public string OptionSetName { get; set; }
        [TsmDatabaseField("OPTION_NAME", IsPrimaryKey = true)]
        public string OptionName { get; set; }
        [TsmDatabaseField("SEQNUMBER", IsPrimaryKey = true)]
        public int SequenceNumber { get; set; }
        public string OptionValue { get; set; }
        public string Force { get; set; }
        public YesNoType Obsolete { get; set; }
        public string WhenObsolete { get; set; }

        // TODO: what exactly is the id? 
        public string ItemId {
            get {
                return "TOBEDEFINED!!!";
            }
        }
    }
}