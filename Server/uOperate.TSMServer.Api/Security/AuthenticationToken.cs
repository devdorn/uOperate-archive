using System;

namespace UOperate.TSMServer.Api.Security {
    public class AuthenticationToken {

        public AuthenticationToken(string username) {
            TimeStamp = DateTime.Now;
            UserName = username;
        }

        internal AuthenticationToken()
        {
        }

        public DateTime TimeStamp { get; private set; }
        public string UserName { get; private set; }

        public static AuthenticationToken AuthenticationTokenFormString(string tokenString)
        {
            AuthenticationToken result = null;
            var splitted = tokenString.Split('~');
            if (splitted.Length == 2)
            {
                result = new AuthenticationToken();
                var ticks = Convert.ToInt64(splitted[1]);
                result.TimeStamp = new DateTime(ticks);
            }
            return result;
        }

        public static string StringFromAuthenticationToken(AuthenticationToken token)
        {
            return string.Format("{0}~{1}", token.UserName, token.TimeStamp.Ticks);
        }

        public override string ToString() {
            return StringFromAuthenticationToken(this);
        }
    }
}