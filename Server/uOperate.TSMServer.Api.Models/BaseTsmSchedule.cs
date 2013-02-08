using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public class BaseTsmSchedule : BaseOperationItem {
        [TsmDatabaseField("SCHEDULE_NAME", IsPrimaryKey = true)]
        public string ScheduleName { get; set; }
        [TsmDatabaseField("DESCRIPTION")]
        public string Description { get; set; }
        [TsmDatabaseField("PRIORITY")]
        public byte Priority { get; set; }
        [TsmDatabaseField("STARTDATE")]
        public DateTime StartDate { get; set; }
        [TsmDatabaseField("STARTTIME")]
        public DateTime StartTime { get; set; }
        [TsmDatabaseField("DURATION")]
        public int Duration { get; set; }
        [TsmDatabaseField("DURUNITS")]
        public string DurationUnits { get; set; }
        [TsmDatabaseField("PERIOD")]
        public int Period { get; set; }
        [TsmDatabaseField("PERUNITS")]
        public string PeriodUnits { get; set; }
        [TsmDatabaseField("DAYOFWEEK")]
        public string DayOfWeek { get; set; }
        [TsmDatabaseField("EXPIRATION")]
        public DateTime Expiration { get; set; }
        [TsmDatabaseField("CHG_TIME")]
        public DateTime LastUpdate { get; set; }
        [TsmDatabaseField("CHG_ADMIN")]
        public string LastUpdateBy { get; set; }
        [TsmDatabaseField("PROFILE")]
        public string Profile { get; set; }
        [TsmDatabaseField("SCHED_STYLE")]
        public string ScheduleStyle { get; set; }
        [TsmDatabaseField("ENH_MONTH")]
        public string Month { get; set; }
        [TsmDatabaseField("DAYOFMONTH")]
        public string DayOfMonth { get; set; }
        [TsmDatabaseField("WEEKOFMONTH")]
        public string WeekOfMonth { get; set; }
    }
}