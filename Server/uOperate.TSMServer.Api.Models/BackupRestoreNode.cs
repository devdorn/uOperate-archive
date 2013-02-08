using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	        IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
BACKUPS 	NODE_NAME	    1	        A	        VARCHAR	64	0	FALSE	Node Name                                                                       
BACKUPS	    FILESPACE_NAME	2	        A	        VARCHAR	1024	0	FALSE	Filespace Name                                                                  
BACKUPS	    FILESPACE_ID	3	        A	        INTEGER	18	0	FALSE	FSID                                                                            
BACKUPS	    STATE	        4	        A	        ENUMERATED(BACKUPSTATE)	16	0	FALSE	File state (active, inactive)                                                   
BACKUPS	    TYPE	        5	        A	        ENUMERATED(OBJECT_TYPE)	16	0	FALSE	Object type                                                                     
BACKUPS	    HL_NAME			                        VARCHAR	8192	0	TRUE	Client high-level name                                                          
BACKUPS	    LL_NAME			                        VARCHAR	512	0	TRUE	Client low-level name                                                           
BACKUPS	    OBJECT_ID			                    DECIMAL	18	0	FALSE	Server object ID for the client object                                          
BACKUPS	    BACKUP_DATE			                    TIMESTAMP	0	0	FALSE	Date/time that the object was backed up                                         
BACKUPS	    DEACTIVATE_DATE			                TIMESTAMP	0	0	TRUE	Date/time that the object was deactivated                                       
BACKUPS	    OWNER			                        VARCHAR	64	0	TRUE	Client object owner                                                             
BACKUPS	    CLASS_NAME			                    VARCHAR	30	0	FALSE	Mgmt Class Name                                                                  
    */
    [TsmDatabaseTableName("BACKUPS")]
    public class BackupRestoreNode : BaseOperationItem {
        [TsmDatabaseField("NODE_NAME", IsPrimaryKey = true)]
        public string NodeName { get; set; }
        public string FilespaceName { get; set; }
        public int FilespaceId { get; set; }
        public BackupStatus FileState { get; set; }
        public ObjectType ObjectType { get; set; }
        public string HLName { get; set; }
        public string LLName { get; set; }
        public decimal ObjectId { get; set; }
        public DateTime BackupDate { get; set; }
        public DateTime DeactivateDate { get; set; }
        public string Owner { get; set; }
        public string ClassName { get; set; }

        // TODO: what exactly is the id? 
        public string ItemId {
            get {
                return "TOBEDEFINED!!!";
            }
        }
    }
}