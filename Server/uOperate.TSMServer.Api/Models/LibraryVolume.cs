using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public class LibraryVolume : BaseOperationItem {
        public string LibraryName { get; set; }
        public string VolumeName { get; set; }
        public string Status { get; set; }
        public string Owner { get; set; }
        public string LastUse { get; set; }
        public int HomeElement { get; set; }
        public int CleaningsLeft { get; set; }
        public string DevType { get; set; }
        public string MediaType { get; set; }

        public LibraryVolume() {
            this.OperationItemType = OperationItemTypes.LibraryVolume;
            this.Title = this.VolumeName;
        }

    
    }
}