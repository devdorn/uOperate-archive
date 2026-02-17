using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
MGMTCLASSES	DOMAIN_NAME	1	A	VARCHAR	30	0	FALSE	Policy Domain Name                                                              
MGMTCLASSES	SET_NAME	2	A	VARCHAR	30	0	FALSE	Policy Set Name                                                                 
MGMTCLASSES	CLASS_NAME	3	A	VARCHAR	30	0	FALSE	Mgmt Class Name                                                                 
MGMTCLASSES	DEFAULTMC			VARCHAR	20	0	FALSE	Default Mgmt Class ?                                                            
MGMTCLASSES	DESCRIPTION			VARCHAR	255	0	TRUE	Description                                                                     
MGMTCLASSES	SPACEMGTECHNIQUE	VARCHAR	80	0	TRUE	Space Management Technique                                                      
MGMTCLASSES	AUTOMIGNONUSE		SMALLINT	0	0	TRUE	Auto-Migrate on Non-Use                                                         
MGMTCLASSES	MIGREQUIRESBKUP		VARCHAR	40	0	TRUE	Migration Requires Backup?                                                      
MGMTCLASSES	MIGDESTINATION		VARCHAR	30	0	TRUE	Migration Destination                                                           
MGMTCLASSES	CHG_TIME			TIMESTAMP	0	0	TRUE	Last Update Date/Time                                                           
MGMTCLASSES	CHG_ADMIN			VARCHAR	30	0	TRUE	Last Update by (administrator)                                                  
MGMTCLASSES	PROFILE			    VARCHAR	500	0	TRUE	Managing profile                                                                
     */
    [TsmDatabaseTable("MGMTCLASSES")]
    public class ManagementClass : BaseOperationItem {
        [TsmFieldContext("DOMAIN_NAME", IsPrimaryKey = true)]
        public string DomainName { get; set; }
        [TsmFieldContext("SET_NAME", IsPrimaryKey = true)]
        public string SetName { get; set; }
        [TsmFieldContext("CLASS_NAME", IsPrimaryKey = true)]
        public string ClassName { get; set; }
        [TsmFieldContext("DEFAULTMC")]
        public string DefaultManagementClass { get; set; }
        [TsmFieldContext("DESCRIPTION")]
        public string ManagementClassDescription { get; set; }
        [TsmFieldContext("SPACEMGTECHNIQUE")]
        public string SpaceManagementTechnique { get; set; }
        [TsmFieldContext("AUTOMIGNONUSE")]
        public int AutoMigrateOnNonUse { get; set; }
        [TsmFieldContext("MIGREQUIRESBKUP")]
        public string MigrationRequiresBackup { get; set; }
        [TsmFieldContext("MIGDESTINATION")]
        public string MigrationDestination { get; set; }
        [TsmFieldContext("PROFILE")]
        public string Profile { get; set; }
        [TsmFieldContext("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("CHG_TIME")]
        public DateTime LastUpdate { get; set; }

        public List<CopyGroup> CpyGroups { get; set; }

        public ManagementClass() {
            this.OperationItemType = OperationItemType.ManagementClass;
        }
    }
}