using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
DATAMOVERS	MOVER_NAME	1	D	VARCHAR	64	0	FALSE	Data Mover Name                                                                 
DATAMOVERS	TYPE			    VARCHAR	15	0	FALSE	Data Mover Type                                                                 
DATAMOVERS	HL_ADDRESS			VARCHAR	1024	0	FALSE	IP Address                                                                      
DATAMOVERS	LL_ADDRESS			VARCHAR	1024	0	FALSE	TCP/IP Port Number                                                              
DATAMOVERS	USER_NAME			VARCHAR	64	0	FALSE	User Name                                                                       
DATAMOVERS	DATA_FORMAT			VARCHAR	30	0	FALSE	Storage Pool Data Format                                                        
DATAMOVERS	ONLINE			    VARCHAR	40	0	FALSE	On-Line                                                                         
DATAMOVERS	LAST_UPDATE_BY		VARCHAR	64	0	FALSE	Last Update by (administrator)                                                  
DATAMOVERS	LAST_UPDATE			TIMESTAMP	0	0	FALSE	Last Update Date/Time           
     * */
    [TsmDatabaseTable("DATAMOVERS")]
    public class Datamover : BaseOperationItem {
        [TsmDatabaseField("MOVER_NAME", IsPrimaryKey = true)]
        public string MoverName { get; set; }
        [TsmDatabaseField("TYPE")]
        public string MoverType { get; set; }
        [TsmDatabaseField("HL_ADDRESS")]
        public string HLAddress { get; set; }
        [TsmDatabaseField("LL_ADDRESS")]
        public string LLAddress { get; set; }
        [TsmDatabaseField("USER_NAME")]
        public string UserName { get; set; }
        [TsmDatabaseField("DATA_FORMAT")]
        public string DataFormat { get; set; }
        [TsmDatabaseField("ONLINE")]
        public string Online { get; set; }
        [TsmDatabaseField("LAST_UPDATE_BY")]
        public string LastUpdateBy { get; set; }
        [TsmDatabaseField("LAST_UPDATE")]
        public DateTime LastUpdate { get; set; }

        public Datamover() {
            this.OperationItemType = OperationItemType.Datamover;
        }
    }
}