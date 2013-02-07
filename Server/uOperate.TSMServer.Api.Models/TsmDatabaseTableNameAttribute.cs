using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    [System.AttributeUsage(System.AttributeTargets.Class 
        | System.AttributeTargets.Struct, AllowMultiple = false)]
    public class TsmDatabaseTableNameAttribute : Attribute {
        public string Name { get; set; }
        public TsmDatabaseTableNameAttribute(string name) {
            this.Name = name;
        }
    }
}
