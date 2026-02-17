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
LIBRARIES	ACS_ID			        INTEGER	0	0	TRUE	ACS Name                                                                          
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
    [TsmDatabaseTable("LIBRARIES")]
    public class Library : BaseOperationItem {
        [TsmFieldContext("LIBRARY_NAME", IsPrimaryKey = true)]
        public string LibraryName { get; set; }
        [TsmFieldContext("LIBRARY_TYPE")]
        public string LibraryType { get; set; }
        [TsmFieldContext("ACS_ID")]
        public int AcsId { get; set; }
        [TsmFieldContext("PRIVATE_CATEGORY")]
        public int PrivateCategory { get; set; }
        [TsmFieldContext("SCRATCH_CATEGORY")]
        public int ScratchCategory { get; set; }
        [TsmFieldContext("WORMSCRATCH_CAT")]
        public int WormScratchCat { get; set; }
        [TsmFieldContext("EXTERNAL_MGR")]
        public string ExternalMgr { get; set; }
        [TsmFieldContext("SHARED")]
        public string Shared { get; set; }
        [TsmFieldContext("LANFREE")]
        public string LanFree { get; set; }
        [TsmFieldContext("OBEYMOUNTRETENTION")]
        public string ObeyMountRetention { get; set; }
        [TsmFieldContext("PRIMARY_LIB_MGR")]
        public string PrimaryLibMgr { get; set; }
        [TsmFieldContext("LIBRARY_SERIAL")]
        public string LibrarySerial { get; set; }
        [TsmFieldContext("AUTOLABEL")]
        public string Autolabel { get; set; }
        [TsmFieldContext("RELABELSCRATCH")]
        public string RelabelScratch { get; set; }
        [TsmFieldContext("RESETDRIVES")]
        public string ResetDrives { get; set; }
        [TsmFieldContext("LAST_UPDATE_BY")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("LAST_UPDATE")]
        public DateTime LastUpdate { get; set; }

        private string name;
        public override string Name {
            get {
                if (name == null) {
                    name = this.LibraryName;
                }
                return name;
            }
            set {
                name = value;
            }
        }

        public Library() {
            this.OperationItemType = OperationItemType.Library;
        }
    }
}