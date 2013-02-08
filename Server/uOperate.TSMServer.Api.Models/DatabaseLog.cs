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
    [TsmDatabaseTable("LOG")]
    public class DatabaseLog : BaseOperationItem {
        [TsmDatabaseField("AVAIL_SPACE_MB")]
        public int AvailableSpace { get; set; }
        [TsmDatabaseField("CAPACITY_MB")]
        public int AssignedCapacity { get; set; }
        [TsmDatabaseField("MAX_EXTENSION_MB")]
        public int MaximumExtension { get; set; }
        [TsmDatabaseField("MAX_REDUCTION_MB")]
        public int MaximumReduction { get; set; }
        [TsmDatabaseField("PAGE_SIZE")]
        public int PageSize { get; set; }
        [TsmDatabaseField("USABLE_PAGES")]
        public int TotalUsablePages { get; set; }
        [TsmDatabaseField("USED_PAGES")]
        public int UsedPages { get; set; }
        [TsmDatabaseField("PCT_UTILIZED")]
        public decimal PctUtil { get; set; }
        [TsmDatabaseField("MAX_PCT_UTILIZED")]
        public decimal MaxPctUtil { get; set; }
        [TsmDatabaseField("PHYSICAL_VOLUMES")]
        public int PhysicalVolumes { get; set; }
        [TsmDatabaseField("LOG_POOL_PAGES")]
        public int LogPoolPages { get; set; }
        [TsmDatabaseField("LOG_POOL_PCT_UTIL")]
        public decimal LogPoolPctUtil { get; set; }
        [TsmDatabaseField("LOG_POOL_PCT_WAIT")]
        public decimal LogPoolPctWait { get; set; }
        [TsmDatabaseField("CONSUMPTION_MB")]
        public decimal CumulativeConsumtion { get; set; }
        [TsmDatabaseField("CONSUMPTION_DATE")]
        public DateTime ConsumptionResetDate { get; set; }

        public DatabaseLog() {
            this.OperationItemType = OperationItemType.DatabaseLog;
        }
    }
}