using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
/*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
GROUP_MEMBER	GROUP_NAME	1	A	VARCHAR	64	0	FALSE	Server Group                                                                    
GROUP_MEMBER	MEMBER_NAME	2	A	VARCHAR	64	0	FALSE	Members                                                                         
GROUP_MEMBER	CHG_TIME			TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
GROUP_MEMBER	CHG_ADMIN			VARCHAR	64	0	FALSE	Last Update by (administrator)                                                  
*/
    [TsmDatabaseTable("GROUP_MEMBER")]
    public class GroupMember : BaseOperationItem {
        [TsmFieldContext("GROUP_NAME", IsPrimaryKey = true)]
        public string GroupName { get; set; }
        [TsmFieldContext("MEMBER_NAME", IsPrimaryKey = true)]
        public string MemberName { get; set; }
        [TsmFieldContext("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("CHG_TIME")]
        public DateTime LastUpdate { get; set; }

        public GroupMember() {
            this.OperationItemType = OperationItemType.GroupMember;
        }
    }

    public class GroupMemberName : BaseOperationItem {
        public GroupMemberName(string name) : this() {
            this.Name = name;
        }

        public GroupMemberName() {
            this.OperationItemType = OperationItemType.GroupMemberName;
        }
    }
}
