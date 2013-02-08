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
    [TsmDatabaseTableName("MGMTCLASSES")]
    public class ManagementClass : BaseOperationItem {
        [TsmDatabaseField("DOMAIN_NAME", IsPrimaryKey = true)]
        public string DomainName { get; set; }
        [TsmDatabaseField("SET_NAME", IsPrimaryKey = true)]
        public string SetName { get; set; }
        [TsmDatabaseField("CLASS_NAME", IsPrimaryKey = true)]
        public string ClassName { get; set; }
        public string DefaultManagementClass { get; set; }
        public string Description { get; set; }
        public string SpaceManagementTechnique { get; set; }
        public byte AutoMigrateOnNonUse { get; set; }
        public string MigrationRequiresBackup { get; set; }
        public string MigrationDestination { get; set; }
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