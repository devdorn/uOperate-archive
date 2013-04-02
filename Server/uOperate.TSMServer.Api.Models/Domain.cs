using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
/*
TABNAME	COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS    
DOMAINS	DOMAIN_NAME	        1	A	VARCHAR	    30	0	FALSE	Policy Domain Name                                                              
DOMAINS	SET_LAST_ACTIVATED			VARCHAR	    30	0	TRUE	Activated Policy Set                                                            
DOMAINS	ACTIVATE_DATE		    	TIMESTAMP	0	0	FALSE	Activation Date/Time                                                            
DOMAINS	DEFMGMTCLASS			    VARCHAR	    30	0	FALSE	Activated Default Mgmt Class                                                    
DOMAINS	NUM_NODES		        	INTEGER	    0	0	FALSE	Number of Registered Nodes                                                      
DOMAINS	BACKRETENTION			    SMALLINT	0	0	FALSE	Backup Retention (Grace Period)                                                 
DOMAINS	ARCHRETENTION			    SMALLINT	0	0	FALSE	Archive Retention (Grace Period)                                                
DOMAINS	DESCRIPTION			        VARCHAR	    255	0	TRUE	Description                                                                     
DOMAINS	CHG_TIME			        TIMESTAMP	0	0	TRUE	Last Update Date/Time                                                           
DOMAINS	CHG_ADMIN			        VARCHAR	    30	0	TRUE	Last Update Date/Time                                                           
DOMAINS	PROFILE			            VARCHAR	    500	0	TRUE	Managing profile                                                                
DOMAINS	ACTIVESTGPOOLS			    VARCHAR	    311	0	TRUE	Active Data Pool List                                                           
*/
    [TsmDatabaseTable("DOMAINS")]
    public class Domain : BaseOperationItem{
        [TsmFieldContext("DOMAIN_NAME", IsPrimaryKey = true)]
        public string DomainName { get; set; }
        [TsmFieldContext("SET_LAST_ACTIVATED")]
        public string ActivatedPolicySet { get; set; }
        [TsmFieldContext("ACTIVATE_DATE")]
        public DateTime ActivateDate { get; set; }
        [TsmFieldContext("DEFMGMTCLASS")]
        public string DefaultMgmtClass { get; set; }
        [TsmFieldContext("NUM_NODES")]
        public int NumNodes { get; set; }
        [TsmFieldContext("BACKRETENTION")]
        public int BackupRetention { get; set; }
        [TsmFieldContext("ARCHRETENTION")]
        public int ArchiveRetention { get; set; }
        [TsmFieldContext("DESCRIPTION")]
        public string DomainDescription { get; set; }
        [TsmFieldContext("PROFILE")]
        public string Profile { get; set; }
        [TsmFieldContext("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("CHG_TIME")]
        public DateTime LastUpdate { get; set; }
        [TsmFieldContext("ACTIVESTGPOOLS")]
        public string ActiveStgPools { get; set; }

        public Domain() {
            this.OperationItemType = OperationItemType.Domain;
        }
    }
}
