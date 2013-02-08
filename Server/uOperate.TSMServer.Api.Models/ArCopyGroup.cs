using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	        IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
AR_COPYGROUPS	DOMAIN_NAME	    1	A	VARCHAR	30	0	FALSE	Policy Domain Name                                                              
AR_COPYGROUPS	SET_NAME	    2	A	VARCHAR	30	0	FALSE	Policy Set Name                                                                 
AR_COPYGROUPS	CLASS_NAME	    3	A	VARCHAR	30	0	FALSE	Mgmt Class Name                                                                 
AR_COPYGROUPS	COPYGROUP_NAME	4	A	VARCHAR	30	0	FALSE	Copy Group Name                                                                 
AR_COPYGROUPS	RETVER			        VARCHAR	8	0	TRUE	Retain Version                                                                  
AR_COPYGROUPS	SERIALIZATION			VARCHAR	30	0	TRUE	Copy Serialization                                                              
AR_COPYGROUPS	DESTINATION			    VARCHAR	30	0	TRUE	Copy Destination                                                                
AR_COPYGROUPS	CHG_TIME			    TIMESTAMP	0	0	TRUE	Last Update Date/Time                                                           
AR_COPYGROUPS	CHG_ADMIN			    VARCHAR	30	0	TRUE	Last Update by (administrator)                                                  
AR_COPYGROUPS	PROFILE			        VARCHAR	500	0	TRUE	Managing profile                                                                
AR_COPYGROUPS	RETINIT			        ENUMERATED(RETINITTYPE)	8	0	FALSE	Retention Initiation                                                            
AR_COPYGROUPS	RETMIN			        INTEGER	0	0	TRUE	Retain Minimum Days                                                             
     */
    [TsmDatabaseTable("AR_COPYGROUPS")]
    public class ArCopyGroup : BaseOperationItem {
        [TsmDatabaseField("DOMAIN_NAME", IsPrimaryKey = true)]
        public string DomainName { get; set; }
        [TsmDatabaseField("SET_NAME", IsPrimaryKey = true)]
        public string SetName { get; set; }
        [TsmDatabaseField("CLASS_NAME", IsPrimaryKey = true)]
        public string ClassName { get; set; }
        [TsmDatabaseField("COPYGROUP_NAME", IsPrimaryKey = true)]
        public string CopyGroupName { get; set; }
        [TsmDatabaseField("RETVER")]
        public string RetainVersion { get; set; }
        [TsmDatabaseField("SERIALIZATION")]
        public string Serialization { get; set; }
        [TsmDatabaseField("DESCRIPTION")]
        public string Destination { get; set; }
        [TsmDatabaseField("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmDatabaseField("CHG_TIME")]
        public DateTime LastUpdate { get; set; }
        [TsmDatabaseField("PROFILE")]
        public string Profile { get; set; }
        [TsmDatabaseField("RETINIT")]
        public string RetentionInitiation { get; set; }
        [TsmDatabaseField("RETMIN")]
        public int RetainMinimumDays { get; set; }

        public ArCopyGroup() {
            this.OperationItemType = OperationItemType.ArCopyGroup;
        }
    }
}