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