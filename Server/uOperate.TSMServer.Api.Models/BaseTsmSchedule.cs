using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public class BaseTsmSchedule : BaseOperationItem {
        [TsmDatabaseField("SCHEDULE_NAME", IsPrimaryKey = true)]
        public string ScheduleName { get; set; }
        public string Description { get; set; }
        public byte Priority { get; set; }
        public DateTime StartDate { get; set; }
        public int Duration { get; set; }
        public string DurationUnits { get; set; }
        public int Period { get; set; }
        public string PeriodUnits { get; set; }
        public string DayOfWeek { get; set; }
        public DateTime Expiration { get; set; }
        public DateTime ChangeTime { get; set; }
        public string ChangeAdmin { get; set; }
        public string Profile { get; set; }
        public string ScheduleStyle { get; set; }
        public string Month { get; set; }
        public string DayOfMonth { get; set; }
        public string WeekOfMonth { get; set; }
    }
}


//ADMIN_SCHEDULES	SCHEDULE_NAME	1	A	VARCHAR	30	0	FALSE	Schedule Name                                                                   
//ADMIN_SCHEDULES	DESCRIPTION			VARCHAR	255	0	TRUE	Description                                                                     
//ADMIN_SCHEDULES	COMMAND			VARCHAR	512	0	TRUE	Command                                                                         
//ADMIN_SCHEDULES	PRIORITY			SMALLINT	0	0	FALSE	Priority                                                                        
//ADMIN_SCHEDULES	STARTDATE			DATE	0	0	FALSE	Start date                                                                      
//ADMIN_SCHEDULES	STARTTIME			TIME	0	0	FALSE	Start time                                                                      
//ADMIN_SCHEDULES	DURATION			INTEGER	0	0	TRUE	Duration                                                                        
//ADMIN_SCHEDULES	DURUNITS			VARCHAR	20	0	FALSE	Duration units                                                                  
//ADMIN_SCHEDULES	PERIOD			INTEGER	0	0	TRUE	Period                                                                          
//ADMIN_SCHEDULES	PERUNITS			VARCHAR	20	0	TRUE	Period units                                                                    
//ADMIN_SCHEDULES	DAYOFWEEK			VARCHAR	60	0	FALSE	Day of Week                                                                     
//ADMIN_SCHEDULES	EXPIRATION			DATE	0	0	TRUE	Expiration                                                                      
//ADMIN_SCHEDULES	ACTIVE			VARCHAR	10	0	FALSE	Active?                                                                         
//ADMIN_SCHEDULES	CHG_TIME			TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
//ADMIN_SCHEDULES	CHG_ADMIN			VARCHAR	30	0	FALSE	Last Update by (administrator)                                                  
//ADMIN_SCHEDULES	PROFILE			VARCHAR	500	0	TRUE	Managing profile                                                                
//ADMIN_SCHEDULES	SCHED_STYLE			VARCHAR	10	0	FALSE	Schedule Style                                                                  
//ADMIN_SCHEDULES	ENH_MONTH			VARCHAR	50	0	TRUE	Month                                                                           
//ADMIN_SCHEDULES	DAYOFMONTH			VARCHAR	255	0	TRUE	Day of Month                                                                    
//ADMIN_SCHEDULES	WEEKOFMONTH			VARCHAR	50	0	TRUE	Week of Month