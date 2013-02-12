using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    public class TsmFieldContextAttribute : BaseFieldContextAttribute {
        public bool IsPrimaryKey { get; set; }
        public string Version { get; set; }
        public string CommandContextName { get; set; }

        public TsmFieldContextAttribute(string name) : base(name) { }

        public TsmFieldContextAttribute(string name, bool isPrimaryKey)
            : this(name) {
            this.IsPrimaryKey = IsPrimaryKey;
        }

        public TsmFieldContextAttribute(string name, bool isPrimaryKey, string version)
            : this(name, isPrimaryKey) {
            this.Version = version;
        }

        public TsmFieldContextAttribute(string name, bool isPrimaryKey, string version, string commandContextName)
            : this(name, isPrimaryKey, version) {
            this.CommandContextName = commandContextName;
        }
    }
}
