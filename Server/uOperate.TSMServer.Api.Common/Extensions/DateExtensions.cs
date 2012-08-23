using System;

namespace uOperate.TSMServer.Api.Common.Extensions {
    public static class DateExtensions {
        /// <summary>
        /// Liefert einen TimeStamp im Format
        /// yyyyMMddHHmmss plus millisekunden.
        /// </summary>
        public static string GetExactTimeStamp(this DateTime time) {
            return time.ToString("yyyyMMddHHmmssfff");
        }

        /// <summary>
        /// Liefert einen TimeStamp im Format
        /// yyyyMMddHHmmss.
        /// </summary>
        public static string GetTimeStamp(this DateTime time) {
            // HH zeigt 24-Stunden-Format, hh zeigt 12-Stunden-Format.         
            return time.ToString("yyyyMMddHHmmsss");
        }
    }
}
