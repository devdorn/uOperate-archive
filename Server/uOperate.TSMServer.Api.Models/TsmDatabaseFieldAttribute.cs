using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    public class TsmDatabaseFieldAttribute : BaseDatabaseFieldAttribute {
        public Type FieldType { get; set; }
        public bool IsPrimaryKey { get; set; }
        public string Version { get; set; }

        public TsmDatabaseFieldAttribute(string name) : base(name) { }

        public TsmDatabaseFieldAttribute(string name, Type fieldType)
            : this(name) {
            this.FieldType = fieldType;
        }

        public TsmDatabaseFieldAttribute(string name, Type fieldType, bool isPrimaryKey)
            : this(name, fieldType) {
            this.IsPrimaryKey = IsPrimaryKey;
        }

        public TsmDatabaseFieldAttribute(string name, Type fieldType, bool isPrimaryKey, string version)
            : this(name, fieldType, isPrimaryKey) {
            this.Version = version;
        }
    }
}
