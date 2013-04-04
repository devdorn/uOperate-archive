using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    public class CopyGroup  {
        public string DomainName { get; set; }
        public string SetName { get; set; }
        public string ClassName { get; set; }
        public string CpyGroupName { get; set; }
        public string RetainVersion { get; set; }
        public string Serialization { get; set; }
        public string Destination { get; set; }
        public string LastUpdateBy { get; set; }
        public DateTime LastUpdate { get; set; }
        public string Profile { get; set; }
        public string RetentionInitiation { get; set; }
        public int RetainMinimumDays { get; set; }
        public string VersionsDataExist { get; set; }
        public string VersionsDataDeleted { get; set; }
        public string RetainExtraVersions { get; set; }
        public string RetainOnlyVersions { get; set; }
        public string CpyMode { get; set; }
        public int Frequency { get; set; }
        public string TocDestination { get; set; }

        public OperationItemType CpyGroupType { get; set; }
    }
}
