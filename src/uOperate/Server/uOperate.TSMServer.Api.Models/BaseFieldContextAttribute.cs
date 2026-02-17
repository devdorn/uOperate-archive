using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    public class BaseFieldContextAttribute : Attribute {
        public string Name { get; set; }
        public BaseFieldContextAttribute(string name) {
            this.Name = name;
        }
    }
}
