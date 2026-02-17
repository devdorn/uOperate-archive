using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS

SERVER_GROUP	GROUP_NAME	1	A	VARCHAR	64	0	FALSE	Server Group                                                                    
SERVER_GROUP	DESCRIPTION			VARCHAR	256	0	TRUE	Description                                                                     
SERVER_GROUP	CHG_TIME			TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
SERVER_GROUP	CHG_ADMIN			VARCHAR	64	0	FALSE	Last Update by (administrator)                                                  
SERVER_GROUP	PROFILE			VARCHAR	500	0	TRUE	Managing profile                                                                #
     */
    [TsmDatabaseTable("SERVER_GROUP")]
    public class ServerGroup : BaseOperationItem {
        [TsmFieldContext("GROUP_NAME", IsPrimaryKey = true)]
        public string GroupName { get; set; }
        [TsmFieldContext("DESCRIPTION")]
        public string GroupDescription { get; set; }
        [TsmFieldContext("PROFILE")]
        public string Profile { get; set; }
        [TsmFieldContext("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("CHG_TIME")]
        public DateTime LastUpdate { get; set; }

        public List<GroupMember> GroupMembers { get; set; }

        public ServerGroup() {
            this.OperationItemType = OperationItemType.ServerGroup;
        }
    }
}
