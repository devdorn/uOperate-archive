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
    [TsmDatabaseTable("STGPOOLS")]
    public class StoragePool : BaseOperationItem {
        [TsmDatabaseField("STGPOOL_NAME", IsPrimaryKey = true)]
        public string StoragePoolName { get; set; }
        [TsmDatabaseField("POOLTYPE")]
        public string StoragePoolType { get; set; }
        [TsmDatabaseField("DEVCLASS")]
        public string DeviceClassName { get; set; }
        [TsmDatabaseField("EST_CAPACITY_MB")]
        public decimal EstimatedCapacity { get; set; }
        [TsmDatabaseField("TRIGGER_PCT_UTIL")]
        public decimal SpaceTriggerUtil { get; set; }
        [TsmDatabaseField("PCT_UTILIZED")]
        public decimal PctUtil { get; set; }
        [TsmDatabaseField("PCT_MIGR")]
        public decimal PctMigr { get; set; }
        [TsmDatabaseField("PCT_LOGICAL")]
        public decimal PctLogical { get; set; }
        [TsmDatabaseField("HIGHMIG")]
        public int HighMigPct { get; set; }
        [TsmDatabaseField("LOWMIG")]
        public int LowMigPct { get; set; }
        [TsmDatabaseField("MIGPROCESS")]
        public int MigrationProcesses { get; set; }
        [TsmDatabaseField("NEXTSTGPOOL")]
        public string NextStoragePool { get; set; }
        [TsmDatabaseField("MAXSIZE")]
        public decimal MaximumSizeThreshold { get; set; }
        [TsmDatabaseField("ACCESS")]
        public string Access { get; set; }
        [TsmDatabaseField("DESCRIPTION")]
        public string Description { get; set; }
        [TsmDatabaseField("OVFLOCATION")]
        public string OverflowLocation { get; set; }
        [TsmDatabaseField("CACHE")]
        public string Cache { get; set; }
        [TsmDatabaseField("COLLOCATE")]
        public string Collocate { get; set; }
        [TsmDatabaseField("RECLAIM")]
        public int ReclamationThreshold { get; set; }
        [TsmDatabaseField("MAXSCRATCH")]
        public int MaximumScratchVolumesAllowed { get; set; }
        [TsmDatabaseField("NUMSCRATCHUSED")]
        public int NumberOfScratchVolumesUsed { get; set; }
        [TsmDatabaseField("REUSEDELAY")]
        public int DelayPeriodForVolumeReuse { get; set; }
        [TsmDatabaseField("MIGR_RUNNING")]
        public string MigrationInProgess { get; set; }
        [TsmDatabaseField("MIGR_MB")]
        public decimal AmountMigrated { get; set; }
        [TsmDatabaseField("MIGR_SECONDS")]
        public int ElapsedMigrationTime { get; set; }
        [TsmDatabaseField("RECLAIMPROCESS")]
        public string ReclamationInProgress { get; set; }
        [TsmDatabaseField("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmDatabaseField("CHG_TIME")]
        public DateTime LastUpdate { get; set; }
        [TsmDatabaseField("RECLAIMSTGPOOL")]
        public string ReclaimStoragePool { get; set; }
        [TsmDatabaseField("MIGDELAY")]
        public int MigrationDelay { get; set; }
        [TsmDatabaseField("MIGCONTINUE")]
        public string MigrationContinue { get; set; }
        [TsmDatabaseField("DATAFORMAT")]
        public string StoragePoolDataFormat { get; set; }
        [TsmDatabaseField("COPYSTGPOOLS")]
        public string CopyStoragePools { get; set; }
        [TsmDatabaseField("ACTIVEDATASTGPOOLS")]
        public string ActiveDataPools { get; set; }
        [TsmDatabaseField("COPYCONTINUE")]
        public string ContinueCopyOnError { get; set; }
        [TsmDatabaseField("CRCDATA")]
        public string CRCData { get; set; }
        [TsmDatabaseField("RECLAIMPROCESS")]
        public int ReclamationProcesses { get; set; }
        [TsmDatabaseField("OFFSITERCLMLIMIT")]
        public string OffsiteReclamationLimit { get; set; }
        [TsmDatabaseField("RECLAMATIONTYPE")]
        public string ReclamationType { get; set; }
        [TsmDatabaseField("SHRED_COUNT")]
        public int ShredCount { get; set; }

        // TBD: wait for Herbert 14.01.13 /bdo

        //[TsmDatabaseField("TBD", Version="6.2")]
        //public string AutoCopy { get; set; }
        //[TsmDatabaseField("TBD", Version="6.1")]
        //public string DeDuplicateData { get; set; }
        //[TsmDatabaseField("TBD", Version="6.1")]
        //public int IdentifyProcess { get; set; }
        //DUP_DATA_NOTSTORED 6.1
        //DEUP_CLIENTDATA 6.2

        // TBD: get data for deviceclass access 

        // information comes from the deviceclass table. We have to query for DeviceClassName.... 
        public DeviceClassAccessStrategie DeviceClassAccessStrategie { get; set; }

        public StoragePool() {
            this.OperationItemType = OperationItemType.StoragePool;
        }
    }
}