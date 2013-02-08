using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
COLLOCGROUP	COLLOCGROUP_NAME	1	A	VARCHAR	30	0	FALSE	Collocation Group Name                                                          
COLLOCGROUP	DESCRIPTION			        VARCHAR	255	0	TRUE	Description                                                                     
COLLOCGROUP	CHG_TIME			        TIMESTAMP	0	0	TRUE	Last Update Date/Time                                                           
COLLOCGROUP	CHG_ADMIN			        VARCHAR	30	0	TRUE	Last Update by (administrator)                                                  
COLLOCGROUP	NODE_NAME			        VARCHAR	64	0	FALSE	Node Name                                                                       
     */
    [TsmDatabaseTable("COLLOCGROUP")]
    public class CollocationGroup : BaseOperationItem {
        [TsmDatabaseField("COLLOCGROUP_NAME", IsPrimaryKey = true)]
        public string CollocationGroupName { get; set; }
        [TsmDatabaseField("DESCRIPTION")]
        public string Description { get; set; }
        [TsmDatabaseField("NODE_NAME")]
        public string NodeName { get; set; }
        [TsmDatabaseField("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmDatabaseField("CHG_TIME")]
        public DateTime LastUpdate { get; set; }

        public CollocationGroup() {
            this.OperationItemType = OperationItemType.CollocationGroup;
        }
    }
}