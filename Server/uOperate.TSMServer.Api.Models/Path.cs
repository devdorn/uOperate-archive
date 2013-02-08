using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
PATHS	SOURCE_NAME	        1	        D	VARCHAR	64	0	FALSE	Source Name                                                                     
PATHS	SOURCE_TYPE	        2	        A	VARCHAR	15	0	FALSE	Source Type                                                                     
PATHS	DESTINATION_NAME	3	        A	VARCHAR	129	0	FALSE	Destination Name                                                                
PATHS	DESTINATION_TYPE	4	        A	VARCHAR	15	0	FALSE	Destination Type                                                                
PATHS	LIBRARY_NAME			            VARCHAR	64	0	TRUE	Library                                                                         
PATHS	NODE_NAME			                VARCHAR	64	0	TRUE	Node Name                                                                       
PATHS	DEVICE			                    VARCHAR	64	0	TRUE	Device                                                                          
PATHS	EXTERNAL_MANAGER			        VARCHAR	1024	0	FALSE	External Manager                                                                
PATHS	LUN			                        VARCHAR	24	0	TRUE	LUN                                                                             
PATHS	INITIATOR_ID			            INTEGER	0	0	FALSE	Initiator                                                                       
PATHS	DIRECTORY			                VARCHAR	128	0	TRUE	Directory                                                                       
PATHS	ONLINE			                    VARCHAR	40	0	FALSE	On-Line                                                                         
PATHS	LAST_UPDATE_BY			            VARCHAR	64	0	FALSE	Last Update by (administrator)                                                  
PATHS	LAST_UPDATE			                TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
     */
    [TsmDatabaseTableName("PATHS")]
    public class Path : BaseOperationItem {
        [TsmDatabaseField("SOURCE_NAME", IsPrimaryKey = true)]
        public string SourceName { get; set; }
        [TsmDatabaseField("SOURCE_TYPE", IsPrimaryKey = true)]
        public string SourceType { get; set; }
        [TsmDatabaseField("DESTINATION_NAME", IsPrimaryKey = true)]
        public string DestinationName { get; set; }
        [TsmDatabaseField("DESTINATION_TYPE", IsPrimaryKey = true)]
        public string DestionationType { get; set; }
        public string LibraryName { get; set; }
        public string NodeName { get; set; }
        public string Device { get; set; }
        public string ExternalManager { get; set; }
        public string Lun { get; set; }
        public int InitiatorId { get; set; }
        public string Directory { get; set; }
        public bool Online { get; set; }
        public bool AutoDetect { get; set; }
        public string LastUpdateBy { get; set; }
        public DateTime LastUpdate { get; set; }

        // TODO: what exactly is the id? 
        public string ItemId {
            get {
                return "TOBEDEFINED!!!";
            }
        }
    }
}