using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {

    public class Library {
        public string LibraryName { get; set; }
        public string LibraryType { get; set; }
        public int AcsId { get; set; }
        public int PrivateCategory { get; set; }
        public int ScratchCategory { get; set; }
        public int WormscratchCat { get; set; }
        public string ExternalMgr { get; set; }
        [JsonProperty("shared")]
        public bool IsShared { get; set; }
        [JsonProperty("lanFree")]
        public bool IsLanFree { get; set; }
        [JsonProperty("obeyMountRetention")]
        public bool IsObeyMountRetention { get; set; }
        public string PrimaryLibMgr { get; set; }
        public string WWNNumber { get; set; }
        public string LibrarySerial { get; set; }
        public string Autolabel { get; set; }
        [JsonProperty("relabelScratch")]
        public bool IsRelabelScratch { get; set; }
        [JsonProperty("resetDrives")]
        public bool IsResetDrives { get; set; }
        public string LastUpdateBy { get; set; }
        public DateTime LastUpdate { get; set; }
    }

    public class Libraries {
        public Libraries() {
            LibraryList = new List<Library>();
        }

        [JsonProperty("libraries")]
        public List<Library> LibraryList { get; set; }
    }
}