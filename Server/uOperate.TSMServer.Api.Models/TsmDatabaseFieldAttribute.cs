using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    public class TsmDatabaseFieldAttribute : BaseDatabaseFieldAttribute {
        public bool IsPrimaryKey { get; set; }
        public string Version { get; set; }

        public TsmDatabaseFieldAttribute(string name) : base(name) { }

        public TsmDatabaseFieldAttribute(string name, bool isPrimaryKey)
            : this(name) {
            this.IsPrimaryKey = IsPrimaryKey;
        }

        public TsmDatabaseFieldAttribute(string name, bool isPrimaryKey, string version)
            : this(name, isPrimaryKey) {
            this.Version = version;
        }
    }
}
