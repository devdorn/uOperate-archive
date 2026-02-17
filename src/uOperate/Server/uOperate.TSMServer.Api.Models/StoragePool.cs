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
        [TsmFieldContext("STGPOOL_NAME", IsPrimaryKey = true)]
        public string StoragePoolName { get; set; }
        [TsmFieldContext("POOLTYPE")]
        public string StoragePoolType { get; set; }
        [TsmFieldContext("DEVCLASS")]
        public string DeviceClassName { get; set; }
        [TsmFieldContext("EST_CAPACITY_MB")]
        public decimal EstimatedCapacity { get; set; }
        [TsmFieldContext("TRIGGER_PCT_UTIL")]
        public decimal SpaceTriggerUtil { get; set; }
        [TsmFieldContext("PCT_UTILIZED")]
        public decimal PctUtil { get; set; }
        [TsmFieldContext("PCT_MIGR")]
        public decimal PctMigr { get; set; }
        [TsmFieldContext("PCT_LOGICAL")]
        public decimal PctLogical { get; set; }
        [TsmFieldContext("HIGHMIG")]
        public int HighMigPct { get; set; }
        [TsmFieldContext("LOWMIG")]
        public int LowMigPct { get; set; }
        [TsmFieldContext("MIGPROCESS")]
        public int MigrationProcesses { get; set; }
        [TsmFieldContext("NEXTSTGPOOL")]
        public string NextStoragePool { get; set; }
        [TsmFieldContext("MAXSIZE")]
        public decimal MaximumSizeThreshold { get; set; }
        [TsmFieldContext("ACCESS")]
        public string Access { get; set; }
        [TsmFieldContext("DESCRIPTION")]
        public string Description { get; set; }
        [TsmFieldContext("OVFLOCATION")]
        public string OverflowLocation { get; set; }
        [TsmFieldContext("CACHE")]
        public string Cache { get; set; }
        [TsmFieldContext("COLLOCATE")]
        public string Collocate { get; set; }
        [TsmFieldContext("RECLAIM")]
        public int ReclamationThreshold { get; set; }
        [TsmFieldContext("MAXSCRATCH")]
        public int MaximumScratchVolumesAllowed { get; set; }
        [TsmFieldContext("NUMSCRATCHUSED")]
        public int NumberOfScratchVolumesUsed { get; set; }
        [TsmFieldContext("REUSEDELAY")]
        public int DelayPeriodForVolumeReuse { get; set; }
        [TsmFieldContext("MIGR_RUNNING")]
        public string MigrationInProgess { get; set; }
        [TsmFieldContext("MIGR_MB")]
        public decimal AmountMigrated { get; set; }
        [TsmFieldContext("MIGR_SECONDS")]
        public int ElapsedMigrationTime { get; set; }
        [TsmFieldContext("RECLAIMPROCESS")]
        public string ReclamationInProgress { get; set; }
        [TsmFieldContext("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("CHG_TIME")]
        public DateTime LastUpdate { get; set; }
        [TsmFieldContext("RECLAIMSTGPOOL")]
        public string ReclaimStoragePool { get; set; }
        [TsmFieldContext("MIGDELAY")]
        public int MigrationDelay { get; set; }
        [TsmFieldContext("MIGCONTINUE")]
        public string MigrationContinue { get; set; }
        [TsmFieldContext("DATAFORMAT")]
        public string StoragePoolDataFormat { get; set; }
        [TsmFieldContext("COPYSTGPOOLS")]
        public string CopyStoragePools { get; set; }
        [TsmFieldContext("ACTIVEDATASTGPOOLS")]
        public string ActiveDataPools { get; set; }
        [TsmFieldContext("COPYCONTINUE")]
        public string ContinueCopyOnError { get; set; }
        [TsmFieldContext("CRCDATA")]
        public string CRCData { get; set; }
        [TsmFieldContext("RECLAIMPROCESS")]
        public int ReclamationProcesses { get; set; }
        [TsmFieldContext("OFFSITERCLMLIMIT")]
        public string OffsiteReclamationLimit { get; set; }
        [TsmFieldContext("RECLAMATIONTYPE")]
        public string ReclamationType { get; set; }
        [TsmFieldContext("SHRED_COUNT")]
        public int ShredCount { get; set; }

        // TBD: wait for Herbert 14.01.13 /bdo
        
        [TsmFieldContext("DEDUP_DATA", Version = "6.1")]
        public string DeDuplicateData { get; set; }
        [TsmFieldContext("DUPPROCESS", Version = "6.1")]
        public int IdentifyProcess { get; set; }
        [TsmFieldContext("DUP_DATA_NOTSTORED", Version = "6.1")]
        public string DuplicationDataNotStored { get; set; }
        [TsmFieldContext("AUTOCOPY", Version = "6.2")]
        public string AutoCopy { get; set; }
        [TsmFieldContext("DEUP_CLIENTDATA", Version = "6.2")]
        public string DeDuplicateClientData { get; set; }
    

        // information comes from the deviceclass table. We have to query for DeviceClassName.... 
        [TsmFieldContext("(select ACCESS_STRATEGY from devclasses where DEVCLASS_NAME=stgpools.DEVCLASS) as ACCESS_STRATEGY")]
        public DeviceClassAccessStrategie DeviceClassAccessStrategie { get; set; }

        private string name;
        public override string Name {
            get {
                if (name == null) {
                    name = this.StoragePoolName;
                }
                return name;
            }
            set {
                name = value;
            }
        }

        public StoragePool() {
            this.OperationItemType = OperationItemType.StoragePool;
        }
    }
}