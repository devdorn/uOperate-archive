using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	COLNAME	       IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
    DB	AVAIL_SPACE_MB			INTEGER	0	0	FALSE	Available Space (MB)                                                            
    DB	CAPACITY_MB			    INTEGER	0	0	FALSE	Assigned Capacity (MB)                                                          
    DB	MAX_EXTENSION_MB		INTEGER	0	0	FALSE	Maximum Extension (MB)                                                          
    DB	MAX_REDUCTION_MB		INTEGER	3	0	FALSE	Maximum Reduction (MB)                                                          
    DB	PAGE_SIZE			    SMALLINT0	0	FALSE	Page Size (bytes)                                                               
    DB	USABLE_PAGES			INTEGER	0	0	FALSE	Total Usable Pages                                                              
    DB	USED_PAGES			    INTEGER	0	0	FALSE	Used Pages                                                                      
    DB	PCT_UTILIZED			DECIMAL	4	1	FALSE	Pct Util                                                                        
    DB	MAX_PCT_UTILIZED		DECIMAL	4	1	FALSE	Max. Pct Util                                                                   
    DB	PHYSICAL_VOLUMES		INTEGER	0	0	FALSE	Physical Volumes                                                                
    DB	BUFF_POOL_PAGES			DECIMAL	12	0	FALSE	Buffer Pool Pages                                                               
    DB	TOTAL_BUFFER_REQ		DECIMAL	12	0	FALSE	Total Buffer Requests                                                           
    DB	CACHE_HIT_PCT			DECIMAL	4	1	FALSE	Cache Hit Pct.                                                                  
    DB	CACHE_WAIT_PCT			DECIMAL	4	1	FALSE	Cache Wait Pct.                                                                 
    DB	BACKUP_RUNNING			VARCHAR	10	0	FALSE	Backup in Progress?                                                             
    DB	BACKUP_TYPE			    VARCHAR	20	0	TRUE	Type of Backup In Progress                                                      
    DB	NUM_BACKUP_INCR			SMALLINT0	0	FALSE	Incrementals Since Last Full                                                    
    DB	BACKUP_CHG_MB			DECIMAL	10	1	FALSE	Changed Since Last Backup (MB)                                                  
    DB	BACKUP_CHG_PCT			DECIMAL	4	1	FALSE	Percentage Changed                                                              
    DB	LAST_BACKUP_DATE		TIMESTAMP	0	0	TRUE	Last Complete Backup Date/Time                                                  
    DB	DB_REORG_EST			INTEGER	0	0	TRUE	Estimate of Recoverable Space (MB)                                              
    DB	DB_REORG_EST_TIME		TIMESTAMP	0	0	TRUE	Last Estimate of Recoverable Space (MB)                                         
    DB	USED_PERM_PAGES			INTEGER	0	0	TRUE	Used Permanent Pages                                                            
    DB	PERM_PAGE_LIMIT			INTEGER	0	0	TRUE	Permanent Page Limit                                                            

DBBACKUPTRIGGER	DEVCLASS			VARCHAR	    31	0	FALSE	Full Device Class                                                               
DBBACKUPTRIGGER	INCRDEVCLASS		VARCHAR	    31	0	FALSE	Incremental Device Class                                                        
DBBACKUPTRIGGER	LOGFULLPCT			SMALLINT	0	0	FALSE	Log Full Percentage                                                             
DBBACKUPTRIGGER	NUMICREMENTAL		SMALLINT	0	0	FALSE	Incrementals Between Fulls                                                      
DBBACKUPTRIGGER	CHG_TIME			TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
DBBACKUPTRIGGER	CHG_ADMIN			VARCHAR	    64	0	FALSE	Last Update by (administrator)                                                  
DBBACKUPTRIGGER	MININTERVAL			SMALLINT	0	0	FALSE	Minimum Backup Interval (minutes)                                               
DBBACKUPTRIGGER	MINLOGFREE			SMALLINT	0	0	FALSE	Minimum Log Percentage Freed      

DBSPACETRIGGER	FULLPCT			    SMALLINT	0	0	FALSE	DB Full Percentage                                                              
DBSPACETRIGGER	EXPANSIONPCT		SMALLINT	0	0	FALSE	DB Space Expansion Percentage                                                   
DBSPACETRIGGER	EXPANSION_PREFIX	VARCHAR	    250	0	FALSE	DB Expansion prefix                                                             
DBSPACETRIGGER	MAXIMUM_DB_SIZE		INTEGER	    0	0	FALSE	DB Maximum Size (Megabytes)                                                     
DBSPACETRIGGER	MIRROR PREFIX 1		VARCHAR	    250	0	FALSE	Mirror Prefix 1                                                                 
DBSPACETRIGGER	MIRROR PREFIX 2		VARCHAR	    250	0	FALSE	Mirror Prefix 2                                                                 
DBSPACETRIGGER	CHG_TIME			TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
DBSPACETRIGGER	CHG_ADMIN			VARCHAR 	64	0	FALSE	Last Update by (administrator) 
     
     * 
     */
    [TsmDatabaseTable("DB")]
    public class TsmDatabase : BaseOperationItem {
        [TsmFieldContext("AVAIL_SPACE_MB")]
        public int AvailableSpace { get; set; }
        [TsmFieldContext("CAPACITY_MB")]
        public int AssignedCapacity { get; set; }
        [TsmFieldContext("MAX_EXTENSION_MB")]
        public int MaximumExtension  { get; set; }
        [TsmFieldContext("MAX_REDUCTION_MB")]
        public int MaximumReduction { get; set; }
        [TsmFieldContext("PAGE_SIZE")]
        public int PageSize { get; set; }
        [TsmFieldContext("USABLE_PAGES")]
        public int TotalUsablePages { get; set; }
        [TsmFieldContext("USED_PAGES")]
        public int UsedPages { get; set; }
        [TsmFieldContext("PCT_UTILIZED")]
        public decimal PctUtil { get; set; }
        [TsmFieldContext("MAX_PCT_UTILIZED")]
        public decimal MaxPctUtil { get; set; }
        [TsmFieldContext("PHYSICAL_VOLUMES")]
        public int PhysicalVolumes { get; set; }
        [TsmFieldContext("BUFF_POOL_PAGES")]
        public decimal BufferPoolPages { get; set; }
        [TsmFieldContext("TOTAL_BUFFER_REQ")]
        public decimal TotalBufferRequests { get; set; }
        [TsmFieldContext("CACHE_HIT_PCT")]
        public decimal CacheHitPct { get; set; }
        [TsmFieldContext("CACHE_WAIT_PCT")]
        public decimal CacheWaitPct { get; set; }
        [TsmFieldContext("BACKUP_RUNNING")]
        public string BackupRunning { get; set; }
        [TsmFieldContext("BACKUP_TYPE")]
        public string BackupType { get; set; }
        [TsmFieldContext("NUM_BACKUP_INCR")]
        public int NumberBackupIncrementals { get; set; }
        [TsmFieldContext("BACKUP_CHG_MB")]
        public decimal BackupChangedMB { get; set; }
        [TsmFieldContext("BACKUP_CHG_PCT")]
        public decimal BackupChangedPct { get; set; }
        [TsmFieldContext("LAST_BACKUP_DATE")]
        public DateTime LastBackupDate { get; set; }
        [TsmFieldContext("DB_REORG_EST")]
        public int DbReorgEst { get; set; }
        [TsmFieldContext("DB_REORG_EST_TIME")]
        public DateTime DbReorgEstTime { get; set; }
        [TsmFieldContext("USED_PERM_PAGES")]
        public int UsedPermPages { get; set; }
        [TsmFieldContext("PERM_PAGE_LIMIT")]
        public int PermPageLimit { get; set; }

        // Backuptrigger
        public string Deviceclass { get; set; }
        public string IncrementalDeviceclass { get; set; }
        public int LogFullPct { get; set; }
        public int NumIncremental { get; set; }
        public int MinInterval { get; set; }
        public int MinLogFree { get; set; }
        
        public bool BackupTriggerExists { get; set; }

        // Spacetrigger
        public int MaximumSize { get; set; }
        public int FullPercentage { get; set; }
        public int ExpansionPercentage { get; set; }
        public string ExpansionPrefix { get; set; }
        public string MirrorPrefix1 { get; set; }
        public string MirrorPrefix2 { get; set; }

        public bool SpaceTriggerExists { get; set; }

        public TsmDatabase() {
            this.OperationItemType = OperationItemType.TsmDatabase;
        }
    }
}
