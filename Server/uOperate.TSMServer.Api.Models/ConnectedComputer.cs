using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    public class ConnectedComputer : BaseOperationItem {
        [TsmFieldContext("COMPRESSION")]
        public string Compression { get; set; }
        [TsmFieldContext("DOMAIN_NAME")]
        public string HLAddress { get; set; }
        [TsmFieldContext("DOMAIN_NAME")]
        public string LLAddress { get; set; }
        [TsmFieldContext("LOCKED")]
        public string Locked { get; set; }
        [TsmFieldContext("LASTACC_TIME")]
        public DateTime LastAccessDate { get; set; }
        [TsmFieldContext("ARCHDELETE")]
        public string ArchiveDeleteAllowed { get; set; }
        [TsmFieldContext("URL")]
        public string Url { get; set; }
        [TsmFieldContext("REG_TIME")]
        public DateTime RegistrationDate { get; set; }
        [TsmFieldContext("REG_ADMIN")]
        public string RegisteringAdmin { get; set; }
        [TsmFieldContext("LASTSESS_COMMMETH")]
        public string CommunicationMethodLastSession { get; set; }
        [TsmFieldContext("LASTSESS_RECVD")]
        public decimal BytesReceivedLastSession { get; set; }
        [TsmFieldContext("LASTSESS_SENT")]
        public decimal BytesSendLastSession { get; set; }
        [TsmFieldContext("LASTSESS_DURATION")]
        public float DurationOfLastSession { get; set; }
        [TsmFieldContext("LASTSESS_IDLEWAIT")]
        public float IdleWaitLastSession { get; set; }
        [TsmFieldContext("LASTSESS_COMMWAIT")]
        public float CommunicationWaitLastSession { get; set; }
        [TsmFieldContext("LASTSESS_MEDIAWAIT")]
        public float MediaWaitLastSession { get; set; }
        [TsmFieldContext("PWSET_TIME")]
        public DateTime PasswordSetDate { get; set; }
        [TsmFieldContext("INVALID_PW_COUNT")]
        public int InvalidSignOnCount { get; set; }
    }
}
