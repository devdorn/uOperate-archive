using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
PROCESSES	PROCESS_NUM	1	A	INTEGER	0	0	FALSE	Process Number                                                                  
PROCESSES	PROCESS			    VARCHAR	64	0	FALSE	Process Description                                                             
PROCESSES	START_TIME			TIMESTAMP	0	0	FALSE	Start Date/Time                                                                 
PROCESSES	FILES_PROCESSED		INTEGER	0	0	TRUE	Files Processed                                                                 
PROCESSES	BYTES_PROCESSED		DECIMAL	18	0	TRUE	Bytes Processed                                                                 
PROCESSES	STATUS			    VARCHAR	2000	0	FALSE	Status                                                                          
    */
    [TsmDatabaseTable("PROCESSES")]
    public class TsmProcess :BaseOperationItem {
        [TsmDatabaseField("PROCESS_NUM", IsPrimaryKey = true)]
        public int ProcessNumber { get; set; }
        [TsmDatabaseField("PROCESS")]
        public string Description { get; set; }
        [TsmDatabaseField("START_TIME")]
        public DateTime StartDate { get; set; }
        [TsmDatabaseField("FILES_PROCESSED")]
        public int FilesProcessed { get; set; }
        [TsmDatabaseField("BYTES_PROCESSED")]
        public decimal BytesProcessed { get; set; }
        [TsmDatabaseField("STATUS")]
        public string Status { get; set; }

        public TsmProcess() {
            this.OperationItemType = OperationItemType.TsmProcess;
        }
    }
}