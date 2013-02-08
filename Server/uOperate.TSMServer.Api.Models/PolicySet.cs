using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
POLICYSETS	DOMAIN_NAME	1	A	VARCHAR	30	0	FALSE	Policy Domain Name                                                              
POLICYSETS	SET_NAME	2	A	VARCHAR	30	0	FALSE	Policy Set Name                                                                 
POLICYSETS	DEFMGMTCLASS		VARCHAR	30	0	TRUE	Default Mgmt Class Name                                                         
POLICYSETS	DESCRIPTION			VARCHAR	255	0	TRUE	Description                                                                     
POLICYSETS	CHG_TIME			TIMESTAMP	0	0	TRUE	Last Update Date/Time                                                           
POLICYSETS	CHG_ADMIN			VARCHAR	30	0	TRUE	Last Update by (administrator)                                                  
POLICYSETS	PROFILE			    VARCHAR	500	0	TRUE	Managing profile                                                                
     */
    [TsmDatabaseTableName("POLICYSETS")]
    public class PolicySet : BaseOperationItem {
        [TsmDatabaseField("DOMAIN_NAME", IsPrimaryKey = true)]
        public string DomainName { get; set; }
        [TsmDatabaseField("SET_NAME", IsPrimaryKey = true)]
        public string SetName { get; set; }
        public string DefaultManagementClass { get; set; }
        public string Description { get; set; }
        public string Profile { get; set; }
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