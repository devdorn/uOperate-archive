using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
MGMTCLASSES	DOMAIN_NAME	1	A	VARCHAR	30	0	FALSE	Policy Domain Name                                                              
MGMTCLASSES	SET_NAME	2	A	VARCHAR	30	0	FALSE	Policy Set Name                                                                 
MGMTCLASSES	CLASS_NAME	3	A	VARCHAR	30	0	FALSE	Mgmt Class Name                                                                 
MGMTCLASSES	DEFAULTMC			VARCHAR	20	0	FALSE	Default Mgmt Class ?                                                            
MGMTCLASSES	DESCRIPTION			VARCHAR	255	0	TRUE	Description                                                                     
MGMTCLASSES	SPACEMGTECHNIQUE			VARCHAR	80	0	TRUE	Space Management Technique                                                      
MGMTCLASSES	AUTOMIGNONUSE			SMALLINT	0	0	TRUE	Auto-Migrate on Non-Use                                                         
MGMTCLASSES	MIGREQUIRESBKUP			VARCHAR	40	0	TRUE	Migration Requires Backup?                                                      
MGMTCLASSES	MIGDESTINATION			VARCHAR	30	0	TRUE	Migration Destination                                                           
MGMTCLASSES	CHG_TIME			TIMESTAMP	0	0	TRUE	Last Update Date/Time                                                           
MGMTCLASSES	CHG_ADMIN			VARCHAR	30	0	TRUE	Last Update by (administrator)                                                  
MGMTCLASSES	PROFILE			VARCHAR	500	0	TRUE	Managing profile                                                                
     */
    public class ManagementClass : BaseOperationItem {
    }
}