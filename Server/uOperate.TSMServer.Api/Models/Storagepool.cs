using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
STGPOOLS	STGPOOL_NAME	1	A	VARCHAR	31	0	FALSE	Storage Pool Name                                                               
STGPOOLS	POOLTYPE			    VARCHAR	31	0	FALSE	Storage Pool Type                                                               
STGPOOLS	DEVCLASS			    VARCHAR	31	0	FALSE	Device Class Name                                                               
STGPOOLS	EST_CAPACITY_MB			DECIMAL	18	1	FALSE	Estimated Capacity                                                              
STGPOOLS	TRIGGER_PCT_UTIL		DECIMAL	4	1	FALSE	Space Trigger Util                                                              
STGPOOLS	PCT_UTILIZED			DECIMAL	4	1	FALSE	Pct Util                                                                        
STGPOOLS	PCT_MIGR			    DECIMAL	4	1	TRUE	Pct Migr                                                                        
STGPOOLS	PCT_LOGICAL			    DECIMAL	4	1	FALSE	Pct Logical                                                                     
STGPOOLS	HIGHMIG			        SMALLINT	0	0	TRUE	High Mig Pct                                                                    
STGPOOLS	LOWMIG			        SMALLINT	0	0	TRUE	Low Mig Pct                                                                     
STGPOOLS	MIGPROCESS			    SMALLINT	0	0	TRUE	Migration Processes                                                             
STGPOOLS	NEXTSTGPOOL			    VARCHAR	31	0	TRUE	Next Storage Pool                                                               
STGPOOLS	MAXSIZE			        DECIMAL	18	0	TRUE	Maximum Size Threshold                                                          
STGPOOLS	ACCESS			        VARCHAR	15	0	TRUE	Access                                                                          
STGPOOLS	DESCRIPTION			    VARCHAR	255	0	TRUE	Description                                                                     
STGPOOLS	OVFLOCATION			    VARCHAR	256	0	TRUE	Overflow Location                                                               
STGPOOLS	CACHE			        VARCHAR	3	0	TRUE	Cache Migrated Files?                                                           
STGPOOLS	COLLOCATE			    VARCHAR	20	0	TRUE	Collocate?                                                                      
STGPOOLS	RECLAIM			        SMALLINT	0	0	TRUE	Reclamation Threshold                                                           
STGPOOLS	MAXSCRATCH			    INTEGER	0	0	TRUE	Maximum Scratch Volumes Allowed                                                 
STGPOOLS	NUMSCRATCHUSED			INTEGER	0	0	TRUE	Number of Scratch Volumes Used                                                  
STGPOOLS	REUSEDELAY			    SMALLINT	0	0	TRUE	Delay Period for Volume Reuse                                                   
STGPOOLS	MIGR_RUNNING			VARCHAR	20	0	TRUE	Migration in Progress?                                                          
STGPOOLS	MIGR_MB			        DECIMAL	4	1	TRUE	Amount Migrated (MB)                                                            
STGPOOLS	MIGR_SECONDS			INTEGER	0	0	TRUE	Elapsed Migration Time (seconds)                                                
STGPOOLS	RECL_RUNNING			VARCHAR	20	0	TRUE	Reclamation in Progress?                                                        
STGPOOLS	CHG_TIME			    TIMESTAMP	0	0	TRUE	Last Update Date/Time                                                           
STGPOOLS	CHG_ADMIN			    VARCHAR	30	0	TRUE	Last Update by (administrator)                                                  
STGPOOLS	RECLAIMSTGPOOL			VARCHAR	31	0	TRUE	Reclaim Storage Pool                                                            
STGPOOLS	MIGDELAY			    INTEGER	0	0	TRUE	Migration Delay                                                                 
STGPOOLS	MIGCONTINUE			    VARCHAR	20	0	TRUE	Migration Continue                                                              
STGPOOLS	DATAFORMAT			    VARCHAR	12	0	TRUE	Storage Pool Data Format                                                        
STGPOOLS	COPYSTGPOOLS			VARCHAR	41	0	TRUE	Copy Storage Pool(s)                                                            
STGPOOLS	ACTIVEDATASTGPOOLS		VARCHAR	41	0	TRUE	Active Data Pool(s)                                                             
STGPOOLS	COPYCONTINUE			VARCHAR	20	0	TRUE	Continue Copy on Error?                                                         
STGPOOLS	CRCDATA			        VARCHAR	9	0	TRUE	CRC Data                                                                        
STGPOOLS	RECLAIMPROCESS			SMALLINT	0	0	TRUE	Reclamation Processes                                                           
STGPOOLS	OFFSITERCLMLIMIT		VARCHAR	8	0	TRUE	Offsite Reclamation Limit                                                       
STGPOOLS	RECLAMATIONTYPE			VARCHAR	9	0	FALSE	Reclamation Type                                                                
STGPOOLS	SHRED_COUNT			    INTEGER	0	0	TRUE	SHRED_COUNT                                                                     
*/
    public class Storagepool : BaseOperationItem {
    }
}