using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS

LIBVOLUMES	LIBRARY_NAME	1	A	VARCHAR	30	0	FALSE	Library Name                                                                    
LIBVOLUMES	VOLUME_NAME	    2	A	VARCHAR	1024	0	FALSE	Volume Name                                                                     
LIBVOLUMES	STATUS			        VARCHAR	16	0	FALSE	Status                                                                          
LIBVOLUMES	OWNER			        VARCHAR	64	0	TRUE	Owner                                                                           
LIBVOLUMES	LAST_USE			    VARCHAR	10	0	TRUE	Last Use                                                                        
LIBVOLUMES	HOME_ELEMENT			INTEGER	10	0	TRUE	Home Element                                                                    
LIBVOLUMES	CLEANINGS_LEFT			INTEGER	4	0	TRUE	Cleanings Left                                                                  
LIBVOLUMES	DEVTYPE			        VARCHAR	4	0	TRUE	Device Type                                                                     
LIBVOLUMES	MEDIATYPE			    VARCHAR	16	0	TRUE	Media Type                                                                      
    */
    [TsmDatabaseTable("LIBVOLUMES")]
    public class LibraryVolume : BaseOperationItem {
        [TsmFieldContext("LIBRARY_NAME", IsPrimaryKey = true)]
        public string LibraryName { get; set; }
        [TsmFieldContext("VOLUME_NAME", IsPrimaryKey = true)]
        public string VolumeName { get; set; }
        [TsmFieldContext("STATUS")]
        public string Status { get; set; }
        [TsmFieldContext("OWNER")]
        public string Owner { get; set; }
        [TsmFieldContext("LAST_USE")]
        public string LastUse { get; set; }
        [TsmFieldContext("HOME_ELEMENT")]
        public int HomeElement { get; set; }
        [TsmFieldContext("CLEANINGS_LEFT")]
        public int CleaningsLeft { get; set; }
        [TsmFieldContext("DEVTYPE")]
        public string DevType { get; set; }
        [TsmFieldContext("MEDIATYPE")]
        public string MediaType { get; set; }

        private string name;
        public override string Name {
            get {
                if (name == null) {
                    name = this.VolumeName;
                }
                return name;
            }
            set {
                name = value;
            }
        }

        public LibraryVolume() {
            this.OperationItemType = OperationItemType.LibraryVolume;
        }
    }
}