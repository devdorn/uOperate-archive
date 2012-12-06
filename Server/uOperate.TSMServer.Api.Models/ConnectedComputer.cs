using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    public class ConnectedComputer : BaseOperationItem {
        public string NodeName { get; set; }
        public CompressTypes Compression { get; set; }
        public string HLAddress { get; set; }
        public string LLAddress { get; set; }
        public YesNoType Locked { get; set; }
        public DateTime LastAccessDate { get; set; }
        public YesNoType ArchiveDeleteAllowed { get; set; }
        public string Url { get; set; }
        public DateTime RegistrationDate { get; set; }
        public string RegisteringAdmin { get; set; }
        public string CommunicationMethodLastSession { get; set; }
        public decimal BytesReceivedLastSession { get; set; }
        public decimal BytesSendLastSession { get; set; }
        public float DurationOfLastSession { get; set; }
        public float IdleWaitLastSession { get; set; }
        public float CommunicationWaitLastSession { get; set; }
        public float MediaWaitLastSession { get; set; }
        public DateTime PasswordSetDate { get; set; }
        public byte InvalidSignOnCount { get; set; }
    }
}
