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
    [TsmDatabaseTableName("VOLUMES")]
    public class StoragePoolVolume : BaseOperationItem {
        [TsmDatabaseField("VOLUME_NAME", IsPrimaryKey = true)]
        public string VolumeName { get; set; }
        public string StoragePoolName { get; set; }
        public string DeviceClassName { get; set; }
        public decimal EstimatedCapacity { get; set; }
        public int ScaledCapacityApplied { get; set; }
        public decimal PctUtil { get; set; }
        public string VolumeStatus { get; set; }
        public string Access { get; set; }
        public decimal PctReclaimableSpace { get; set; }
        public string ScratchVolume { get; set; }
        public string InErrorState { get; set; }
        public byte NumberOfWritableSides { get; set; }
        public int NumberOfTimesMounted { get; set; }
        public int WritePassNumber { get; set; }
        public DateTime DateLastWritten { get; set; }
        public DateTime DateLastRead { get; set; }
        public DateTime DateBecamePending { get; set; }
        public int NumberOfWriteErrors { get; set; }
        public int NumberOfReadErrors { get; set; }
        public string VolumeLocation { get; set; }
        public string MvsLanfreeCapable { get; set; }
        public DateTime BeginReclaimPeriod { get; set; }
        public DateTime EndReclaimPeriod { get; set; }
        public string DriveEncryptionKeyManager { get; set; }
        public string LastUpdateBy { get; set; }
        public DateTime LastUpdate { get; set; }

        public StoragePoolVolume() {
            this.OperationItemType = OperationItemType.StoragePoolVolume;
        }
    }
}