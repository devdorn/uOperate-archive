using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
ADMINS	ADMIN_NAME	1	A	VARCHAR	64	0	FALSE	Administrator Name                                                              
ADMINS	LASTACC_TIME		TIMESTAMP	0	0	TRUE	Last Access Date/Time                                                           
ADMINS	PWSET_TIME			TIMESTAMP	0	0	TRUE	Password Set Date/Time                                                          
ADMINS	CONTACT			    VARCHAR	128	0	TRUE	Contact                                                                         
ADMINS	LOCKED			    ENUMERATED(YESNO_TYPE)	9	0	FALSE	Locked?                                                                         
ADMINS	INVALID_PW_COUNT	SMALLINT	0	0	TRUE	Invalid Sign-on Count                                                           
ADMINS	SYSTEM_PRIV			VARCHAR	80	0	FALSE	System Privilege                                                                
ADMINS	POLICY_PRIV			VARCHAR	100	0	FALSE	Policy Privilege                                                                
ADMINS	STORAGE_PRIV		VARCHAR	100	0	FALSE	Storage Privilege                                                               
ADMINS	ANALYST_PRIV		VARCHAR	80	0	FALSE	Analyst Privilege                                                               
ADMINS	OPERATOR_PRIV		VARCHAR	80	0	FALSE	Operator Privilege                                                              
ADMINS	CLIENT_ACCESS		VARCHAR	500	0	FALSE	Client Access Privilege                                                         
ADMINS	CLIENT_OWNER		VARCHAR	500	0	FALSE	Client Owner Privilege                                                          
ADMINS	REG_TIME			TIMESTAMP	0	0	FALSE	Registration Date/Time                                                          
ADMINS	REG_ADMIN			VARCHAR	64	0	TRUE	Registering Administrator                                                       
ADMINS	PROFILE			    VARCHAR	500	0	TRUE	Managing profile                                                                
ADMINS	PASSEXP			    INTEGER	0	0	FALSE	Password Expiration Period                                                      
ADMINS	EMAIL_ADDRESS		VARCHAR	512	0	FALSE	Email Address                                                                   
     */
    [TsmDatabaseTable("ADMINS")]
    public class TsmAdministrator : BaseOperationItem {
        [TsmFieldContext("ADMIN_NAME", IsPrimaryKey = true)]
        public string AdministratorName { get; set; }
        [TsmFieldContext("LASTACC_TIME")]
        public DateTime LastAccessDate { get; set; }
        [TsmFieldContext("PWSET_TIME")]
        public DateTime PasswordSetDate { get; set; }
        [TsmFieldContext("CONTACT")]
        public string Contact { get; set; }
        [TsmFieldContext("LOCKED")]
        public string Locked { get; set; }
        [TsmFieldContext("INVALID_PW_COUNT")]
        public int InvalidSignOnCount { get; set; }
        [TsmFieldContext("SYSTEM_PRIV")]
        public string SystemPrivilege { get; set; }
        [TsmFieldContext("POLICY_PRIV")]
        public string PolicyPrivilege { get; set; }
        [TsmFieldContext("STORAGE_PRIV")]
        public string StoragePrivilege { get; set; }
        [TsmFieldContext("ANALYST_PRIV")]
        public string AnalystPrivilege { get; set; }
        [TsmFieldContext("OPERATOR_PRIV")]
        public string OperatorPrivilege { get; set; }
        [TsmFieldContext("CLIENT_ACCESS")]
        public string ClientAccessPrivilege { get; set; }
        [TsmFieldContext("CLIENT_OWNER")]
        public string ClientOwnerPrivilege { get; set; }
        [TsmFieldContext("REG_TIME")]
        public DateTime RegistrationDate { get; set; }
        [TsmFieldContext("REG_ADMIN")]
        public string RegisteringAdmin { get; set; }
        [TsmFieldContext("PROFILE")]
        public string Profile { get; set; }
        [TsmFieldContext("PASSEXP")]
        public int PasswordExpirationPeriod { get; set; }
        [TsmFieldContext("EMAIL_ADDRESS")]
        public string EmailAddress { get; set; }

        public TsmAdministrator() {
            this.OperationItemType = OperationItemType.TsmAdministrator;
        }
    }
}