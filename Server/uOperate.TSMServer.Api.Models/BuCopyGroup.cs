using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
 /*
TABNAME	    COLNAME	            IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
BU_COPYGROUPS	DOMAIN_NAME	        1	A	VARCHAR	30	0	FALSE	Policy Domain Name                                                              
BU_COPYGROUPS	SET_NAME	        2	A	VARCHAR	30	0	FALSE	Policy Set Name                                                                 
BU_COPYGROUPS	CLASS_NAME	        3	A	VARCHAR	30	0	FALSE	Mgmt Class Name                                                                 
BU_COPYGROUPS	COPYGROUP_NAME	    4	A	VARCHAR	30	0	FALSE	Copy Group Name                                                                 
BU_COPYGROUPS	VEREXISTS			        VARCHAR	8	0	TRUE	Versions Data Exists                                                            
BU_COPYGROUPS	VERDELETED			        VARCHAR	8	0	TRUE	Versions Data Deleted                                                           
BU_COPYGROUPS	RETEXTRA			        VARCHAR	8	0	TRUE	Retain Extra Versions                                                           
BU_COPYGROUPS	RETONLY			            VARCHAR	8	0	TRUE	Retain Only Version                                                             
BU_COPYGROUPS	MODE			            VARCHAR	30	0	TRUE	Copy Mode                                                                       
BU_COPYGROUPS	SERIALIZATION			    VARCHAR	30	0	TRUE	Copy Serialization                                                              
BU_COPYGROUPS	FREQUENCY			        SMALLINT	30	0	TRUE	Copy Frequency                                                                  
BU_COPYGROUPS	DESTINATION			        VARCHAR	30	0	TRUE	Copy Destination                                                                
BU_COPYGROUPS	TOC_DESTINATION			    VARCHAR	30	0	TRUE	Table of Contents (TOC) Destination                                             
BU_COPYGROUPS	CHG_TIME			        TIMESTAMP	0	0	TRUE	Last Update Date/Time                                                           
BU_COPYGROUPS	CHG_ADMIN			        VARCHAR	30	0	TRUE	Last Update by (administrator)                                                  
BU_COPYGROUPS	PROFILE			            VARCHAR	500	0	TRUE	Managing profile                                                                
 */

    [TsmDatabaseTable("BU_COPYGROUPS")]
    public class BuCopyGroup : BaseOperationItem {
        [TsmFieldContext("DOMAIN_NAME", IsPrimaryKey = true)]
        public string DomainName { get; set; }
        [TsmFieldContext("SET_NAME", IsPrimaryKey = true)]
        public string SetName { get; set; }
        [TsmFieldContext("CLASS_NAME", IsPrimaryKey = true)]
        public string ClassName { get; set; }
        [TsmFieldContext("COPYGROUP_NAME", IsPrimaryKey = true)]
        public string CpyGroupName { get; set; }
        [TsmFieldContext("VEREXISTS")]
        public string VersionsDataExist { get; set; }
        [TsmFieldContext("VERDELETED")]
        public string VersionsDataDeleted { get; set; }
        [TsmFieldContext("RETEXTRA")]
        public string RetainExtraVersions { get; set; }
        [TsmFieldContext("RETONLY")]
        public string RetainOnlyVersions { get; set; }
        [TsmFieldContext("MODE")]
        public string CpyMode { get; set; }
        [TsmFieldContext("SERIALIZATION")]
        public string Serialization { get; set; }
        [TsmFieldContext("FREQUENCY")]
        public int Frequency { get; set; }
        [TsmFieldContext("DESTINATION")]
        public string Destination { get; set; }
        [TsmFieldContext("TOC_DESTINATION")]
        public string TocDestination { get; set; }
        [TsmFieldContext("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("CHG_TIME")]
        public DateTime LastUpdate { get; set; }
        [TsmFieldContext("PROFILE")]
        public string Profile { get; set; }

        public BuCopyGroup() {
            this.OperationItemType = OperationItemType.BuCopyGroup;
        }
    }
}
