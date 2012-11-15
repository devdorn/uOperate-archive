using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    public class Drive {
        public string LibraryName { get; set; }
        public string DriveName { get; set; }
        public string DeviceType { get; set; }
        [JsonProperty("online")]
        public bool IsOnline { get; set; }
        public string ReadFormats { get; set; }
        public string WriteFormats { get; set; }
        public string ElementId { get; set; }
        public string AcsDriveId { get; set; }
        public string DriveSerial { get; set; }
        public string DriveState { get; set; }
        public string AllocatedTo { get; set; }       
        public string CleaningFrequency { get; set; }
        public string VolumeName { get; set; }
        public string LastUpdateBy { get; set; }
        public DateTime LastUpdate { get; set; }
    }

    public class Drives {
        public Drives() {
            DriveList = new List<Drive>();
        }

        [JsonProperty("drives")]
        public List<Drive> DriveList { get; set; }
    }
}