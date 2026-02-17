using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public class BaseTsmSchedule : BaseOperationItem {
        [TsmFieldContext("SCHEDULE_NAME", IsPrimaryKey = true)]
        public string ScheduleName { get; set; }
        [TsmFieldContext("DESCRIPTION")]
        public string Description { get; set; }
        [TsmFieldContext("PRIORITY")]
        public int Priority { get; set; }
        [TsmFieldContext("STARTDATE")]
        public DateTime StartDate { get; set; }
        [TsmFieldContext("STARTTIME")]
        public DateTime StartTime { get; set; }
        [TsmFieldContext("DURATION")]
        public int Duration { get; set; }
        [TsmFieldContext("DURUNITS")]
        public string DurationUnits { get; set; }
        [TsmFieldContext("PERIOD")]
        public int Period { get; set; }
        [TsmFieldContext("PERUNITS")]
        public string PeriodUnits { get; set; }
        [TsmFieldContext("DAYOFWEEK")]
        public string DayOfWeek { get; set; }
        [TsmFieldContext("EXPIRATION")]
        public DateTime Expiration { get; set; }
        [TsmFieldContext("CHG_TIME")]
        public DateTime LastUpdate { get; set; }
        [TsmFieldContext("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmFieldContext("PROFILE")]
        public string Profile { get; set; }
        [TsmFieldContext("SCHED_STYLE")]
        public string ScheduleStyle { get; set; }
        [TsmFieldContext("ENH_MONTH")]
        public string Month { get; set; }
        [TsmFieldContext("DAYOFMONTH")]
        public string DayOfMonth { get; set; }
        [TsmFieldContext("WEEKOFMONTH")]
        public string WeekOfMonth { get; set; }
    }
}