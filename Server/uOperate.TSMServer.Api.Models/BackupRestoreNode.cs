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
    [TsmDatabaseTable("BACKUPS")]
    public class BackupRestoreNode : BaseOperationItem {
        [TsmDatabaseField("NODE_NAME", IsPrimaryKey = true)]
        public string NodeName { get; set; }
        [TsmDatabaseField("FILESPACE_NAME", IsPrimaryKey = true)]
        public string FilespaceName { get; set; }
        [TsmDatabaseField("FILESPACE_ID", IsPrimaryKey = true)]
        public int FilespaceId { get; set; }
        [TsmDatabaseField("STATE", IsPrimaryKey = true)]
        public string FileState { get; set; }
        [TsmDatabaseField("TYPE", IsPrimaryKey = true)]
        public string ObjectType { get; set; }
        [TsmDatabaseField("HL_NAME")]
        public string HLName { get; set; }
        [TsmDatabaseField("LL_NAME")]
        public string LLName { get; set; }
        [TsmDatabaseField("OBJECT_ID")]
        public decimal ObjectId { get; set; }
        [TsmDatabaseField("BACKUP_DATE")]
        public DateTime BackupDate { get; set; }
        [TsmDatabaseField("DEACTIVATE_DATE")]
        public DateTime DeactivateDate { get; set; }
        [TsmDatabaseField("OWNER")]
        public string Owner { get; set; }
        [TsmDatabaseField("CLASS_NAME")]
        public string ClassName { get; set; }

        public BackupRestoreNode() {
            this.OperationItemType = OperationItemType.BackupRestoreNode;
        }
    }
}