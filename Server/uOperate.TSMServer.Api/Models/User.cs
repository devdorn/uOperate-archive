using System;

namespace UOperate.TSMServer.Api.Models {

    public class User {
        public string Username { get; set; }
        public string Password { get; set; }
        public Guid CompanyIdentifier { get; set; }
    }
}