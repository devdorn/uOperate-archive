using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
LIBRARIES	LIBRARY_NAME	1	A	VARCHAR	30	0	FALSE	Library Name                                                                    
LIBRARIES	LIBRARY_TYPE			VARCHAR	10	0	FALSE	Library Type                                                                    
LIBRARIES	ACS_ID			        INTEGER	0	0	TRUE	ACS Id                                                                          
LIBRARIES	PRIVATE_CATEGORY		INTEGER	0	0	TRUE	Private Category                                                                
LIBRARIES	SCRATCH_CATEGORY		INTEGER	0	0	TRUE	Scratch Category                                                                
LIBRARIES	EXTERNAL_MGR			VARCHAR	1024	0	TRUE	External Manager                                                                
LIBRARIES	SHARED			        ENUMERATED(YESNO_TYPE)	9	0	TRUE	Shared                                                                          
LIBRARIES	LANFREE			        ENUMERATED(YESNO_TYPE)	9	0	TRUE	LanFree                                                                         
LIBRARIES	OBEYMOUNTRETENTION		ENUMERATED(YESNO_TYPE)	9	0	TRUE	ObeyMountRetention                                                              
LIBRARIES	PRIMARY_LIB_MGR			VARCHAR	64	0	TRUE	Primary Library Manager                                                         
LIBRARIES	AUTOLABEL			    VARCHAR	24	0	TRUE	AutoLabel                                                                       
LIBRARIES	LAST_UPDATE_BY			VARCHAR	64	0	FALSE	Last Update by (administrator)                                                  
LIBRARIES	LAST_UPDATE			    TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
LIBRARIES	LIBRARY_SERIAL			VARCHAR	64	0	FALSE	Serial Number                                                                   
LIBRARIES	WORMSCRATCH_CAT			INTEGER	0	0	TRUE	WORM Scratch Category                                                           
LIBRARIES	RESETDRIVES			    ENUMERATED(YESNO_TYPE)	9	0	TRUE	Reset Drives                                                                    
LIBRARIES	RELABELSCRATCH			ENUMERATED(YESNO_TYPE)	9	0	TRUE	Relabel Scratch                                                                      
     */
    public class Library : BaseOperationItem {
        public string LibraryName { get; set; }
        public string LibraryType { get; set; }
        public int AcsId { get; set; }
        public int PrivateCategory { get; set; }
        public int ScratchCategory { get; set; }
        public int WormscratchCat { get; set; }
        public string ExternalMgr { get; set; }
        [JsonProperty("shared")]
        public bool IsShared { get; set; }
        [JsonProperty("lanFree")]
        public bool IsLanFree { get; set; }
        [JsonProperty("obeyMountRetention")]
        public bool IsObeyMountRetention { get; set; }
        public string PrimaryLibMgr { get; set; }
        [JsonProperty("WWNNumber")]
        public string WWNNumber { get; set; }
        public string LibrarySerial { get; set; }
        public string Autolabel { get; set; }
        [JsonProperty("relabelScratch")]
        public bool IsRelabelScratch { get; set; }
        [JsonProperty("resetDrives")]
        public bool IsResetDrives { get; set; }
        public string LastUpdateBy { get; set; }
        public DateTime LastUpdate { get; set; }

        public Library() {
            this.OperationItemType = OperationItemTypes.Library;
        }
    }
}