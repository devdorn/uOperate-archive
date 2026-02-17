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
    public class TsmDatabaseLog : BaseOperationItem {
        [TsmFieldContext("AVAIL_SPACE_MB")]
        public int AvailableSpace { get; set; }
        [TsmFieldContext("CAPACITY_MB")]
        public int AssignedCapacity { get; set; }
        [TsmFieldContext("MAX_EXTENSION_MB")]
        public int MaximumExtension { get; set; }
        [TsmFieldContext("MAX_REDUCTION_MB")]
        public int MaximumReduction { get; set; }
        [TsmFieldContext("PAGE_SIZE")]
        public int PageSize { get; set; }
        [TsmFieldContext("USABLE_PAGES")]
        public int TotalUsablePages { get; set; }
        [TsmFieldContext("USED_PAGES")]
        public int UsedPages { get; set; }
        [TsmFieldContext("PCT_UTILIZED")]
        public decimal PctUtil { get; set; }
        [TsmFieldContext("MAX_PCT_UTILIZED")]
        public decimal MaxPctUtil { get; set; }
        [TsmFieldContext("PHYSICAL_VOLUMES")]
        public int PhysicalVolumes { get; set; }
        [TsmFieldContext("LOG_POOL_PAGES")]
        public int LogPoolPages { get; set; }
        [TsmFieldContext("LOG_POOL_PCT_UTIL")]
        public decimal LogPoolPctUtil { get; set; }
        [TsmFieldContext("LOG_POOL_PCT_WAIT")]
        public decimal LogPoolPctWait { get; set; }
        [TsmFieldContext("CONSUMPTION_MB")]
        public decimal CumulativeConsumtion { get; set; }
        [TsmFieldContext("CONSUMPTION_DATE")]
        public DateTime ConsumptionResetDate { get; set; }

        // Spacetrigger
        public int MaximumSize { get; set; }
        public int FullPercentage { get; set; }
        public int ExpansionPercentage { get; set; }
        public string ExpansionPrefix { get; set; }
        public string MirrorPrefix1 { get; set; }
        public string MirrorPrefix2 { get; set; }
        public bool SpaceTriggerExists { get; set; }

        public TsmDatabaseLog() {
            this.OperationItemType = OperationItemType.TsmDatabaseLog;
        }
    }
}