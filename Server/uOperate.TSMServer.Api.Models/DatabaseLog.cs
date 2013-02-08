using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
LOG	AVAIL_SPACE_MB			    INTEGER	0	0	FALSE	Available Space (MB)                                                            
LOG	CAPACITY_MB			        INTEGER	0	0	FALSE	Assigned Capacity (MB)                                                          
LOG	MAX_EXTENSION_MB			INTEGER	0	0	FALSE	Maximum Extension (MB)                                                          
LOG	MAX_REDUCTION_MB			INTEGER	0	0	FALSE	Maximum Reduction (MB)                                                          
LOG	PAGE_SIZE			        SMALLINT	0	0	FALSE	Page Size (bytes)                                                               
LOG	USABLE_PAGES			    INTEGER	0	0	FALSE	Total Usable Pages                                                              
LOG	USED_PAGES			        INTEGER	0	0	FALSE	Used Pages                                                                      
LOG	PCT_UTILIZED			    DECIMAL	4	1	FALSE	Pct Util                                                                        
LOG	MAX_PCT_UTILIZED			DECIMAL	4	1	FALSE	Max. Pct Util                                                                   
LOG	PHYSICAL_VOLUMES			INTEGER	0	0	FALSE	Physical Volumes                                                                
LOG	LOG_POOL_PAGES			    INTEGER	0	0	FALSE	Log Pool Pages                                                                  
LOG	LOG_POOL_PCT_UTIL			DECIMAL	5	2	FALSE	Log Pool Pct. Util                                                              
LOG	LOG_POOL_PCT_WAIT			DECIMAL	5	2	FALSE	Log Pool Pct. Wait                                                              
LOG	CONSUMPTION_MB			    DECIMAL	18	2	FALSE	Cumulative Consumption (MB)                                                     
LOG	CONSUMPTION_DATE			TIMESTAMP	0	0	TRUE	Consumption Reset Date/Time                                                     
     */
    [TsmDatabaseTableName("LOG")]
    public class DatabaseLog : BaseOperationItem {
        public int AvailableSpace { get; set; }
        public int AssignedCapacity { get; set; }
        public int MaximumExtension { get; set; }
        public int MaximumReduction { get; set; }
        public byte PageSize { get; set; }
        public int TotalUsablePages { get; set; }
        public int UsedPages { get; set; }
        public decimal PctUtil { get; set; }
        public decimal MaxPctUtil { get; set; }
        public int PhysicalVolumes { get; set; }
        public int LogPoolPages { get; set; }
        public decimal LogPoolPctUtil { get; set; }
        public decimal LogPoolPctWait { get; set; }
        public decimal CumulativeConsumtion { get; set; }
        public DateTime ConsumptionResetDate { get; set; }

        public DatabaseLog() {
            this.OperationItemType = OperationItemType.DatabaseLog;
        }
    }
}