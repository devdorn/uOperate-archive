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
    [TsmDatabaseTableName("LIBVOLUMES")]
    public class LibraryVolume : BaseOperationItem {
        [TsmDatabaseField("LIBRARY_NAME", IsPrimaryKey = true)]
        public string LibraryName { get; set; }
        [TsmDatabaseField("VOLUME_NAME", IsPrimaryKey = true)]
        public string VolumeName { get; set; }
        public string Status { get; set; }
        public string Owner { get; set; }
        public string LastUse { get; set; }
        public int HomeElement { get; set; }
        public int CleaningsLeft { get; set; }
        public string DevType { get; set; }
        public string MediaType { get; set; }

        public LibraryVolume() {
            this.OperationItemType = OperationItemType.LibraryVolume;
        }

        // TODO: what exactly is the id? 
        public string ItemId {
            get {
                return "TOBEDEFINED!!!";
            }
        }
    }
}