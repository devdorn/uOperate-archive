using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
POLICYSETS	DOMAIN_NAME	1	A	VARCHAR	30	0	FALSE	Policy Domain Name                                                              
POLICYSETS	SET_NAME	2	A	VARCHAR	30	0	FALSE	Policy Set Name                                                                 
POLICYSETS	DEFMGMTCLASS			VARCHAR	30	0	TRUE	Default Mgmt Class Name                                                         
POLICYSETS	DESCRIPTION			VARCHAR	255	0	TRUE	Description                                                                     
POLICYSETS	CHG_TIME			TIMESTAMP	0	0	TRUE	Last Update Date/Time                                                           
POLICYSETS	CHG_ADMIN			VARCHAR	30	0	TRUE	Last Update by (administrator)                                                  
POLICYSETS	PROFILE			VARCHAR	500	0	TRUE	Managing profile                                                                
     
     */
    public class PolicySet : BaseOperationItem {
    }
}