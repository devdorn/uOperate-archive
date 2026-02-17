using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
VOLUMES	VOLUME_NAME	1	A	VARCHAR	1025	0	FALSE	Volume Name                                                                     
VOLUMES	STGPOOL_NAME		VARCHAR	31	0	FALSE	Storage Pool Name                                                               
VOLUMES	DEVCLASS_NAME		VARCHAR	31	0	FALSE	Device Class Name                                                               
VOLUMES	EST_CAPACITY_MB		DECIMAL	18	1	FALSE	Estimated Capacity                                                              
VOLUMES	SCALEDCAP_APPLIED	INTEGER	0	0	TRUE	Scaled Capacity Applied                                                         
VOLUMES	PCT_UTILIZED		DECIMAL	4	1	FALSE	Pct Util                                                                        
VOLUMES	STATUS			    VARCHAR	20	0	TRUE	Volume Status                                                                   
VOLUMES	ACCESS			    VARCHAR	20	0	TRUE	Access                                                                          
VOLUMES	PCT_RECLAIM			DECIMAL	4	1	TRUE	Pct. Reclaimable Space                                                          
VOLUMES	SCRATCH			    VARCHAR	20	0	TRUE	Scratch Volume?                                                                 
VOLUMES	ERROR_STATE			VARCHAR	20	0	TRUE	In Error State?                                                                 
VOLUMES	NUM_SIDES			SMALLINT	0	0	TRUE	Number of Writable Sides                                                        
VOLUMES	TIMES_MOUNTED		INTEGER	0	0	TRUE	Number of Times Mounted                                                         
VOLUMES	WRITE_PASS			INTEGER	0	0	TRUE	Write Pass Number                                                               
VOLUMES	LAST_WRITE_DATE		TIMESTAMP	0	0	TRUE	Approx. Date Last Written                                                       
VOLUMES	LAST_READ_DATE		TIMESTAMP	0	0	TRUE	Approx. Date Last Read                                                          
VOLUMES	PENDING_DATE		TIMESTAMP	0	0	TRUE	Date Became Pending                                                             
VOLUMES	WRITE_ERRORS		INTEGER	0	0	TRUE	Number of Write Errors                                                          
VOLUMES	READ_ERRORS			INTEGER	0	0	TRUE	Number of Read Errors                                                           
VOLUMES	LOCATION			VARCHAR	256	0	TRUE	Volume Location                                                                 
VOLUMES	MVSLF_CAPABLE		VARCHAR	3	0	FALSE	Volume is MVS Lanfree Capable                                                   
VOLUMES	CHG_TIME			TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
VOLUMES	CHG_ADMIN			VARCHAR	30	0	FALSE	Last Update by (administrator)                                                  
VOLUMES	BEGIN_RCLM_DATE		TIMESTAMP	0	0	TRUE	Begin Reclaim Period                                                            
VOLUMES	END_RCLM_DATE		TIMESTAMP	0	0	TRUE	End Reclaim Period                                                              
VOLUMES	VOL_ENCR_KEYMGR		VARCHAR	30	0	TRUE	Drive Encryption Key Manager                                                    
     */
    [TsmDatabaseTable("VOLUMES")]
    public class StoragePoolVolume : BaseOperationItem {
        [TsmFieldContext("VOLUME_NAME", IsPrimaryKey = true)]
        public string VolumeName { get; set; }
        [TsmFieldContext("STGPOOL_NAME")]
        public string StoragePoolName { get; set; }
        [TsmFieldContext("DEVCLASS_NAME")]
        public string DeviceClassName { get; set; }
        [TsmFieldContext("EST_CAPACITY_MB")]
        public decimal EstimatedCapacity { get; set; }
        [TsmFieldContext("SCALEDCAP_APPLIED")]
        public int ScaledCapacityApplied { get; set; }
        [TsmFieldContext("PCT_UTILIZED")]
        public decimal PctUtil { get; set; }
        [TsmFieldContext("STATUS")]
        public string VolumeStatus { get; set; }
        [TsmFieldContext("ACCESS")]
        public string Access { get; set; }
        [TsmFieldContext("PCT_RECLAIM")]
        public decimal PctReclaimableSpace { get; set; }
        [TsmFieldContext("SCRATCH")]
        public string ScratchVolume { get; set; }
        [TsmFieldContext("ERROR_STATE")]
        public string ErrorState { get; set; }
        [TsmFieldContext("NUM_SIDES")]
        public int NumberOfWritableSides { get; set; }
        [TsmFieldContext("TIMES_MOUNTED")]
        public int NumberOfTimesMounted { get; set; }
        [TsmFieldContext("WRITE_PASS")]
        public int WritePassNumber { get; set; }
        [TsmFieldContext("LAST_WRITE_DATE")]
        public DateTime DateLastWritten { get; set; }
        [TsmFieldContext("LAST_READ_DATE")]
        public DateTime DateLastRead { get; set; }
        [TsmFieldContext("PENDING_DATE")]
        public DateTime DateBecamePending { get; set; }
        [TsmFieldContext("WRITE_ERRORS")]
        public int NumberOfWriteErrors { get; set; }
        [TsmFieldContext("READ_ERRORS")]
        public int NumberOfReadErrors { get; set; }
        [TsmFieldContext("LOCATION")]
        public string VolumeLocation { get; set; }
        [TsmFieldContext("MVSLF_CAPABLE")]
        public string MvsLanfreeCapable { get; set; }
        [TsmFieldContext("BEGIN_RCLM_DATE")]
        public DateTime BeginReclaimPeriod { get; set; }
        [TsmFieldContext("END_RCLM_DATE")]
        public DateTime EndReclaimPeriod { get; set; }
        [TsmFieldContext("VOL_ENCR_KEYMGR")]
        public string DriveEncryptionKeyManager { get; set; }
        [TsmFieldContext("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("CHG_TIME")]
        public DateTime LastUpdate { get; set; }

        // information comes from the deviceclass table. We have to query for DeviceClassName.... 
        //[TsmFieldContext("(select ACCESS_STRATEGY from devclasses where DEVCLASS_NAME=volumes.DEVCLASS) as ACCESS_STRATEGY")]
        // Value should be filled by current selected StoragePool to save database requests!
        //public DeviceClassAccessStrategie DeviceClassAccessStrategie { get; set; }

        // information comes from the stgpools table. We have to query for DeviceClassName.... 
        //[TsmFieldContext("(select RECLAMATIONTYPE from stgpools where STGPOOL_NAME=volumes.STGPOOL_NAME) as RECLAMATIONTYPE")]
        // Value should be filled by current selected StoragePool to save database requests!
        //public string ReclamationType { get; set; }

        public StoragePoolVolume() {
            this.OperationItemType = OperationItemType.StoragePoolVolume;
        }
    }
}