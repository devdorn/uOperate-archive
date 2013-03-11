using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    /*
    TABNAME	    COLNAME	       IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
    DEVCLASSES	DEVCLASS_NAME	1	A	VARCHAR	30	0	FALSE	Device Class Name                                                               
    DEVCLASSES	ACCESS_STRATEGY			VARCHAR	12	0	FALSE	Device Access Strategy                                                          
    DEVCLASSES	STGPOOL_COUNT			INTEGER	0	0	FALSE	Storage Pool Count                                                              
    DEVCLASSES	DEVTYPE			        VARCHAR	16	0	TRUE	Device Type                                                                     
    DEVCLASSES	FORMAT			        VARCHAR	16	0	TRUE	Format                                                                          
    DEVCLASSES	CAPACITY			    VARCHAR	40	0	TRUE	Est/Max Capacity                                                                
    DEVCLASSES	MOUNTLIMIT			    VARCHAR	10	0	TRUE	Mount Limit                                                                     
    DEVCLASSES	MOUNTWAIT			    INTEGER	0	0	TRUE	Mount Wait (min)                                                                
    DEVCLASSES	MOUNTRETENTION			INTEGER	0	0	TRUE	Mount Retention (min)                                                           
    DEVCLASSES	PREFIX			        VARCHAR	8	0	TRUE	Label Prefix                                                                    
    DEVCLASSES	LIBRARY_NAME			VARCHAR	30	0	TRUE	Library                                                                         
    DEVCLASSES	DIRECTORY			    VARCHAR	1025	0	TRUE	Directory                                                                       
    DEVCLASSES	SERVERNAME			    VARCHAR	64	0	TRUE	Server Name                                                                     
    DEVCLASSES	RETRYPERIOD			    INTEGER	0	0	TRUE	Retry Period                                                                    
    DEVCLASSES	RETRYINTERVAL			INTEGER	0	0	TRUE	Retry Interval                                                                  
    DEVCLASSES	SHARED			        VARCHAR	3	0	TRUE	Shared                                                                          
    DEVCLASSES	HLADDRESS			    VARCHAR	1025	0	FALSE	HLAddr                                                                          
    DEVCLASSES	MINCAPACITY			    VARCHAR	40	0	TRUE	Minimum Capacity                                                                
    DEVCLASSES	WORM			        VARCHAR	3	0	TRUE	WORM                                                                            
    DEVCLASSES	DRIVE_ENCRYPTION		VARCHAR	5	0	TRUE	Drive Encryption                                                                
    DEVCLASSES	SCALECAPACITY			INTEGER	0	0	TRUE	Scaled Capacity                                                                 
    DEVCLASSES	LAST_UPDATE_BY			VARCHAR	64	0	TRUE	Last Update by (administrator)                                                  
    DEVCLASSES	LAST_UPDATE			    TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
     */
    [TsmDatabaseTable("DEVCLASSES")]
    public class Deviceclass : BaseOperationItem {
        [TsmFieldContext("DEVCLASS_NAME", IsPrimaryKey = true)]
        public string DeviceClassName { get; set; }
        [TsmFieldContext("ACCESS_STRATEGY")]
        public DeviceClassAccessStrategie DeviceClassAccessStrategie { get; set; }
        [TsmFieldContext("STGPOOL_COUNT")]
        public int StoragePoolCount { get; set; }
        [TsmFieldContext("DEVTYPE")]
        public string DeviceType { get; set; }
        [TsmFieldContext("FORMAT")]
        public string Format { get; set; }
        [TsmFieldContext("CAPACITY")]
        public string Capcity { get; set; }
        [TsmFieldContext("MOUNTLIMIT")]
        public string MountLimit { get; set; }
        [TsmFieldContext("MOUNTWAIT")]
        public int MountWait { get; set; }
        [TsmFieldContext("MOUNTRETENTION")]
        public int MountRetention { get; set; }
        [TsmFieldContext("PREFIX")]
        public string Prefix { get; set; }
        [TsmFieldContext("LIBRARY_NAME")]
        public string LibraryName { get; set; }
        [TsmFieldContext("DIRECTORY")]
        public string Directory { get; set; }
        [TsmFieldContext("SERVERNAME")]
        public string ServerName { get; set; }
        [TsmFieldContext("RETRYPERIOD")]
        public int RetryPeriod { get; set; }
        [TsmFieldContext("RETRYINTERVAL")]
        public int RetryInterval { get; set; }
        [TsmFieldContext("SHARED")]
        public string Shared { get; set; }
        [TsmFieldContext("HLADDRESS")]
        public string HLAddress { get; set; }
        [TsmFieldContext("MINCAPACITY")]
        public string MinimumCapacity { get; set; }
        [TsmFieldContext("WORM")]
        public string Worm { get; set; }
        [TsmFieldContext("DRIVE_ENCRYPTION")]
        public string DriveEncryption { get; set; }
        [TsmFieldContext("SCALECAPACITY")]
        public int ScaledCapacity { get; set; }
        [TsmFieldContext("LAST_UPDATE_BY")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("LAST_UPDATE")]
        public DateTime LastUpdate { get; set; }

        public Deviceclass() {
            this.OperationItemType = OperationItemType.Deviceclass;
        }
    }
}
