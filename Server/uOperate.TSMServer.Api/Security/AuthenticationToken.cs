using System;

namespace uOperate.TSMServer.Api.Security {
    public class AuthenticationToken {

        public AuthenticationToken()
        {
            TimeStamp = DateTime.Now;
        }

        public DateTime TimeStamp { get; set; }
    }
}