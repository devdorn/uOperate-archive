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
    [TsmDatabaseTable("ASSOCIATIONS")]
    public class Association : BaseOperationItem {
        [TsmDatabaseField("DOMAIN_NAME", IsPrimaryKey = true)]
        public string DomainName { get; set; }
        [TsmDatabaseField("SCHEDULE_NAME", IsPrimaryKey = true)]
        public string ScheduleName { get; set; }
        [TsmDatabaseField("NODE_NAME")]
        public string NodeName { get; set; }
        [TsmDatabaseField("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmDatabaseField("CHG_TIME")]
        public DateTime LastUpdate { get; set; }

        public Association() {
            this.OperationItemType = OperationItemType.Association;
        }
    }
}