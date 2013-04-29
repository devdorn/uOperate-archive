using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	            IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
CLIENT_SCHEDULES	DOMAIN_NAME	    1	A	VARCHAR	30	0	FALSE	Policy Domain Name                                                              
CLIENT_SCHEDULES	SCHEDULE_NAME	2	A	VARCHAR	30	0	FALSE	Schedule Name                                                                   
CLIENT_SCHEDULES	DESCRIPTION			    VARCHAR	255	0	TRUE	Description                                                                     
CLIENT_SCHEDULES	ACTION			        VARCHAR	20	0	FALSE	Action                                                                          
CLIENT_SCHEDULES	OPTIONS			        VARCHAR	512	0	TRUE	Options                                                                         
CLIENT_SCHEDULES	OBJECTS			        VARCHAR	512	0	TRUE	Objects                                                                         
CLIENT_SCHEDULES	PRIORITY			    SMALLINT	0	0	FALSE	Priority                                                                        
CLIENT_SCHEDULES	STARTDATE			    DATE	0	0	FALSE	Start date                                                                      
CLIENT_SCHEDULES	STARTTIME			    TIME	0	0	FALSE	Start time                                                                      
CLIENT_SCHEDULES	DURATION			    INTEGER	0	0	TRUE	Duration                                                                        
CLIENT_SCHEDULES	DURUNITS			    VARCHAR	20	0	FALSE	Duration units                                                                  
CLIENT_SCHEDULES	PERIOD			        INTEGER	0	0	TRUE	Period                                                                          
CLIENT_SCHEDULES	PERUNITS		        VARCHAR	20	0	TRUE	Period units                                                                    
CLIENT_SCHEDULES	DAYOFWEEK			    VARCHAR	60	0	FALSE	Day of Week                                                                     
CLIENT_SCHEDULES	EXPIRATION			    DATE	0	0	TRUE	Expiration                                                                      
CLIENT_SCHEDULES	CHG_TIME			    TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
CLIENT_SCHEDULES	CHG_ADMIN			    VARCHAR	30	0	FALSE	Last Update by (administrator)                                                  
CLIENT_SCHEDULES	PROFILE			        VARCHAR	500	0	TRUE	Managing profile                                                                
CLIENT_SCHEDULES	SCHED_STYLE			    VARCHAR	10	0	FALSE	Schedule Style                                                                  
CLIENT_SCHEDULES	ENH_MONTH			    VARCHAR	50	0	TRUE	Month                                                                           
CLIENT_SCHEDULES	DAYOFMONTH			    VARCHAR	255	0	TRUE	Day of Month                                                                    
CLIENT_SCHEDULES	WEEKOFMONTH			    VARCHAR	50	0	TRUE	Week of Month                                                                   
     */
    [TsmDatabaseTable("CLIENT_SCHEDULES")]
    public class ClientSchedule : BaseTsmSchedule {
        [TsmFieldContext("DOMAIN_NAME", IsPrimaryKey = true)]
        public string DomainName { get; set; }
        [TsmFieldContext("ACTION")]
        public string Action { get; set; }
        [TsmFieldContext("OPTIONS")]
        public string Options { get; set; }
        [TsmFieldContext("OBJECTS")]
        public string Objects { get; set; }
        [TsmFieldContext("SUB_ACTION", Version="6.2")]
        public string SubAction { get; set; }
        
        public ClientSchedule() {
            this.OperationItemType = OperationItemType.ClientSchedule;
        }
    }
}