using System;

namespace uOperate.TSMServer.Api.Models {

    public class User {
        public string Username { get; set; }
        public string Password { get; set; }
        public Guid CompanyIdentifier { get; set; }
    }
}