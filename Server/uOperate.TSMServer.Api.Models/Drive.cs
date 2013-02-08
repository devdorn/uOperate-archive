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
        [TsmDatabaseField("LIBRARY_NAME", IsPrimaryKey = true)]
        public string LibraryName { get; set; }
        [TsmDatabaseField("DRIVE_NAME", IsPrimaryKey = true)]
        public string DriveName { get; set; }
        [TsmDatabaseField("DEVICE_TYPE")]
        public string DeviceType { get; set; }
        [TsmDatabaseField("ONLINE")]
        public string Online { get; set; }
        [TsmDatabaseField("READ_FORMATS")]
        public string ReadFormats { get; set; }
        [TsmDatabaseField("WRITE_FORMATS")]
        public string WriteFormats { get; set; }
        [TsmDatabaseField("ELEMENT")]
        public int ElementId { get; set; }
        [TsmDatabaseField("ACS_DRIVE_ID")]
        public string AcsDriveId { get; set; }
        [TsmDatabaseField("DRIVE_SERIAL")]
        public string DriveSerial { get; set; }
        [TsmDatabaseField("DRIVE_STATE")]
        public string DriveState { get; set; }
        [TsmDatabaseField("ALLOCATED_TO")]
        public string AllocatedTo { get; set; }
        [TsmDatabaseField("CLEAN_FREQ")]
        public string CleaningFrequency { get; set; }
        [TsmDatabaseField("VOLUME_NAME")]
        public string VolumeName { get; set; }
        [TsmDatabaseField("LAST_UPDATE_BY")]
        public string LastUpdateBy { get; set; }
        [TsmDatabaseField("LAST_UPDATE")]
        public DateTime LastUpdate { get; set; }

        public Drive() {
            this.OperationItemType = OperationItemType.Drive;
        }
    }
}