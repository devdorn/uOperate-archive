using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	        COLNAME	     IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
ASSOCIATIONS	DOMAIN_NAME	    1	A	VARCHAR	30	0	FALSE	Policy Domain Name                                                              
ASSOCIATIONS	SCHEDULE_NAME	2	A	VARCHAR	30	0	FALSE	Schedule Name                                                                   
ASSOCIATIONS	NODE_NAME			    VARCHAR	64	0	FALSE	Associated Nodes                                                                
ASSOCIATIONS	CHG_TIME			    TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
ASSOCIATIONS	CHG_ADMIN			    VARCHAR	30	0	FALSE	Last Update by (administrator)                                                   
     */
    [TsmDatabaseTableName("ASSOCIATIONS")]
    public class Association : BaseOperationItem {
        [TsmDatabaseField("DOMAIN_NAME", IsPrimaryKey = true)]
        public string DomainName { get; set; }
        [TsmDatabaseField("SCHEDULE_NAME", IsPrimaryKey = true)]
        public string ScheduleName { get; set; }
        public string NodeName { get; set; }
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