using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	       IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
STGPOOLS	STGPOOL_NAME	1	A	VARCHAR	31	0	FALSE	Storage Pool Name                                                               
STGPOOLS	POOLTYPE			    VARCHAR	31	0	FALSE	Storage Pool Type                                                               
STGPOOLS	DEVCLASS			    VARCHAR	31	0	FALSE	Device Class Name                                                               
STGPOOLS	EST_CAPACITY_MB			DECIMAL	18	1	FALSE	Estimated Capacity                                                              
STGPOOLS	TRIGGER_PCT_UTIL		DECIMAL	4	1	FALSE	Space Trigger Util                                                              
STGPOOLS	PCT_UTILIZED			DECIMAL	4	1	FALSE	Pct Util                                                                        
STGPOOLS	PCT_MIGR			    DECIMAL	4	1	TRUE	Pct Migr                                                                        
STGPOOLS	PCT_LOGICAL			    DECIMAL	4	1	FALSE	Pct Logical                                                                     
STGPOOLS	HIGHMIG			        SMALLINT	0	0	TRUE	High Mig Pct                                                                    
STGPOOLS	LOWMIG			        SMALLINT	0	0	TRUE	Low Mig Pct                                                                     
STGPOOLS	MIGPROCESS			    SMALLINT	0	0	TRUE	Migration Processes                                                             
STGPOOLS	NEXTSTGPOOL			    VARCHAR	31	0	TRUE	Next Storage Pool                                                               
STGPOOLS	MAXSIZE			        DECIMAL	18	0	TRUE	Maximum Size Threshold                                                          
STGPOOLS	ACCESS			        VARCHAR	15	0	TRUE	Access                                                                          
STGPOOLS	DESCRIPTION			    VARCHAR	255	0	TRUE	Description                                                                     
STGPOOLS	OVFLOCATION			    VARCHAR	256	0	TRUE	Overflow Location                                                               
STGPOOLS	CACHE			        VARCHAR	3	0	TRUE	Cache Migrated Files?                                                           
STGPOOLS	COLLOCATE			    VARCHAR	20	0	TRUE	Collocate?                                                                      
STGPOOLS	RECLAIM			        SMALLINT	0	0	TRUE	Reclamation Threshold                                                           
STGPOOLS	MAXSCRATCH			    INTEGER	0	0	TRUE	Maximum Scratch Volumes Allowed                                                 
STGPOOLS	NUMSCRATCHUSED			INTEGER	0	0	TRUE	Number of Scratch Volumes Used                                                  
STGPOOLS	REUSEDELAY			    SMALLINT	0	0	TRUE	Delay Period for Volume Reuse                                                   
STGPOOLS	MIGR_RUNNING			VARCHAR	20	0	TRUE	Migration in Progress?                                                          
STGPOOLS	MIGR_MB			        DECIMAL	4	1	TRUE	Amount Migrated (MB)                                                            
STGPOOLS	MIGR_SECONDS			INTEGER	0	0	TRUE	Elapsed Migration Time (seconds)                                                
STGPOOLS	RECL_RUNNING			VARCHAR	20	0	TRUE	Reclamation in Progress?                                                        
STGPOOLS	CHG_TIME			    TIMESTAMP	0	0	TRUE	Last Update Date/Time                                                           
STGPOOLS	CHG_ADMIN			    VARCHAR	30	0	TRUE	Last Update by (administrator)                                                  
STGPOOLS	RECLAIMSTGPOOL			VARCHAR	31	0	TRUE	Reclaim Storage Pool                                                            
STGPOOLS	MIGDELAY			    INTEGER	0	0	TRUE	Migration Delay                                                                 
STGPOOLS	MIGCONTINUE			    VARCHAR	20	0	TRUE	Migration Continue                                                              
STGPOOLS	DATAFORMAT			    VARCHAR	12	0	TRUE	Storage Pool Data Format                                                        
STGPOOLS	COPYSTGPOOLS			VARCHAR	41	0	TRUE	Copy Storage Pool(s)                                                            
STGPOOLS	ACTIVEDATASTGPOOLS		VARCHAR	41	0	TRUE	Active Data Pool(s)                                                             
STGPOOLS	COPYCONTINUE			VARCHAR	20	0	TRUE	Continue Copy on Error?                                                         
STGPOOLS	CRCDATA			        VARCHAR	9	0	TRUE	CRC Data                                                                        
STGPOOLS	RECLAIMPROCESS			SMALLINT	0	0	TRUE	Reclamation Processes                                                           
STGPOOLS	OFFSITERCLMLIMIT		VARCHAR	8	0	TRUE	Offsite Reclamation Limit                                                       
STGPOOLS	RECLAMATIONTYPE			VARCHAR	9	0	FALSE	Reclamation Type                                                                
STGPOOLS	SHRED_COUNT			    INTEGER	0	0	TRUE	SHRED_COUNT                                                                     
*/
    [TsmDatabaseTableName("STGPOOLS")]
    public class StoragePool : BaseOperationItem {
        [TsmDatabaseField("STGPOOL_NAME", IsPrimaryKey=true)]
        public string StoragePoolName { get; set; }
        [TsmDatabaseField("POOLTYPE")]
        public string StoragePoolType { get; set; }
        public string DeviceClassName { get; set; }
        [TsmDatabaseField("EST_CAPACITY_MB")]
        public decimal EstimatedCapacity { get; set; }
        public decimal SpaceTriggerUtil { get; set; }
        public decimal PctUtil { get; set; }
        public decimal PctMigr { get; set; }
        public decimal PctLogical { get; set; }
        [TsmDatabaseField("HIGHMIG")]
        public byte HighMigPct { get; set; }
        public byte LowMigPct { get; set; }
        public byte MigrationProcesses { get; set; }
        public string NextStoragePool { get; set; }
        public decimal MaximumSizeThreshold { get; set; }
        public string Access { get; set; }
        public string Description { get; set; }
        public string OverflowLocation { get; set; }
        public string Cache { get; set; }
        public string Collocate { get; set; }
        public byte ReclamationThreshold { get; set; }
        public int MaximumScratchVolumesAllowed { get; set; }
        public int NumberOfScratchColumesUsed { get; set; }
        public byte DelayPeriodForVolumeReuse { get; set; }
        public string MigrationInProgess { get; set; }
        public decimal AmountMigrated { get; set; }
        public int ElapsedMigrationTime { get; set; }
        public string ReclamationInProgress { get; set; }
        public string LastUpdateBy { get; set; }
        [TsmDatabaseField("CHG_TIME")]
        public DateTime LastUpdate { get; set; }
        public string ReclaimStoragePool { get; set; }
        public int MigrationDelay { get; set; }
        public bool MigrationContinue { get; set; }
        public string StoragePoolDataFormat { get; set; }
        public string CopyStoragePools { get; set; }
        public string ActiveDataPools { get; set; }
        public bool ContinueCopyOnError { get; set; }
        public bool CRCData { get; set; }
        public byte ReclamationProcesses { get; set; }
        public string OffsiteReclamationLimit { get; set; }
        public string ReclamationType { get; set; }
        public int ShredCount { get; set; }
        public string AutoCopy { get; set; }
        public bool DeDuplicateData { get; set; }
        public int IdentifyProcess { get; set; }
        
        // information comes from the deviceclass table. We have to query for DeviceClassName.... 
        public DeviceClassAccessStrategie DeviceClassAccessStrategie { get; set; }

        public StoragePool() {
            this.OperationItemType = OperationItemType.StoragePool;
        }
    }
}