using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
    TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
    
    DRIVES	LIBRARY_NAME	1	A	    VARCHAR	30	0	FALSE	Library Name                                                                    
    DRIVES	DRIVE_NAME	    2	A	    VARCHAR	30	0	FALSE	Drive Name                                                                      
    DRIVES	DEVICE_TYPE			        VARCHAR	16	0	FALSE	Device Type                                                                     
    DRIVES	ONLINE			            VARCHAR	40	0	FALSE	On-Line                                                                         
    DRIVES	READ_FORMATS			    VARCHAR	16	0	FALSE	Read Formats                                                                    
    DRIVES	WRITE_FORMATS			    VARCHAR	16	0	FALSE	Write Formats                                                                   
    DRIVES	ELEMENT			            SMALLINT	0	0	TRUE	Element                                                                         
    DRIVES	ACS_DRIVE_ID			    VARCHAR	15	0	TRUE	ACS DriveId                                                                     
    DRIVES	DRIVE_STATE			        VARCHAR	40	0	TRUE	Drive State                                                                     
    DRIVES	ALLOCATED_TO			    VARCHAR	64	0	TRUE	Allocated to                                                                    
    DRIVES	LAST_UPDATE_BY			    VARCHAR	64	0	FALSE	Last Update by (administrator)                                                  
    DRIVES	LAST_UPDATE			        TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
    DRIVES	CLEAN_FREQ			        VARCHAR	10	0	TRUE	Cleaning Frequency (Gigabytes/ASNEEDED/NONE)                                    
    DRIVES	DRIVE_SERIAL			    VARCHAR	64	0	FALSE	Serial Number                                                                   
    DRIVES	VOLUME_NAME			        VARCHAR	1024	0	TRUE	Volume Name                                                                          
         */
    [TsmDatabaseTable("DRIVES")]
    public class Drive : BaseOperationItem {
        [TsmFieldContext("LIBRARY_NAME", CommandContextName = "library_name", IsPrimaryKey = true)]
        public string LibraryName { get; set; }
        [TsmFieldContext("DRIVE_NAME", CommandContextName = "drive_name", IsPrimaryKey = true)]
        public string DriveName { get; set; }
        [TsmFieldContext("DEVICE_TYPE")]
        public string DeviceType { get; set; }
        [TsmFieldContext("ONLINE")]
        public string Online { get; set; }
        [TsmFieldContext("READ_FORMATS")]
        public string ReadFormats { get; set; }
        [TsmFieldContext("WRITE_FORMATS")]
        public string WriteFormats { get; set; }
        [TsmFieldContext("ELEMENT")]
        public int ElementId { get; set; }
        [TsmFieldContext("ACS_DRIVE_ID")]
        public string AcsDriveId { get; set; }
        [TsmFieldContext("DRIVE_SERIAL")]
        public string DriveSerial { get; set; }
        [TsmFieldContext("DRIVE_STATE")]
        public string DriveState { get; set; }
        [TsmFieldContext("ALLOCATED_TO")]
        public string AllocatedTo { get; set; }
        [TsmFieldContext("CLEAN_FREQ")]
        public string CleaningFrequency { get; set; }
        [TsmFieldContext("VOLUME_NAME")]
        public string VolumeName { get; set; }
        [TsmFieldContext("LAST_UPDATE_BY")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("LAST_UPDATE")]
        public DateTime LastUpdate { get; set; }

        private string name;
        public override string Name {
            get {
                if (name == null) {
                    name = this.DriveName;
                }
                return name;
            }
            set {
                name = value;
            }
        }

        public Drive() {
            this.OperationItemType = OperationItemType.Drive;
        }
    }
}