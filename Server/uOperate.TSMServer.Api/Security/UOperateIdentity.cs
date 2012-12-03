using System;
using UOperate.TSMServer.Api.Models;

namespace UOperate.TSMServer.Api.Security {
    public class UOperateIdentity : System.Security.Principal.IIdentity {

        public UOperateIdentity(User user) {
            if (user == null)
                throw new ArgumentNullException("user");
            User = user;
        }

        public User User { get; set; }

        #region Implementation of IIdentity

        /// <summary>
        /// Gets the name of the current user.
        /// </summary>
        /// <returns>
        /// The name of the user on whose behalf the code is running.
        /// </returns>
        public string Name {
            get { return User.Username; }
        }

        /// <summary>
        /// Gets the type of authentication used.
        /// </summary>
        /// <returns>
        /// The type of authentication used to identify the user.
        /// </returns>
        public string AuthenticationType { get { return "custom"; } }

        /// <summary>
        /// Gets a value that indicates whether the user has been authenticated.
        /// </summary>
        /// <returns>
        /// true if the user was authenticated; otherwise, false.
        /// </returns>
        public bool IsAuthenticated {
            get { return !string.IsNullOrWhiteSpace(Name); }
        }

        #endregion
    }
}