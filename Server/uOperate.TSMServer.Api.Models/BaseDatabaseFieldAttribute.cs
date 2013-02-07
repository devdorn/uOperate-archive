using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    public class BaseDatabaseFieldAttribute : Attribute {
        public string Name { get; set; }
        public BaseDatabaseFieldAttribute(string name) {
            this.Name = name;
        }
    }
}
