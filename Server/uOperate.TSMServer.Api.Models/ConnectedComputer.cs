using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Models {
    public class ConnectedComputer : BaseOperationItem {
        [TsmDatabaseField("COMPRESSION")]
        public string Compression { get; set; }
        [TsmDatabaseField("DOMAIN_NAME")]
        public string HLAddress { get; set; }
        [TsmDatabaseField("DOMAIN_NAME")]
        public string LLAddress { get; set; }
        [TsmDatabaseField("LOCKED")]
        public string Locked { get; set; }
        [TsmDatabaseField("LASTACC_TIME")]
        public DateTime LastAccessDate { get; set; }
        [TsmDatabaseField("ARCHDELETE")]
        public string ArchiveDeleteAllowed { get; set; }
        [TsmDatabaseField("URL")]
        public string Url { get; set; }
        [TsmDatabaseField("REG_TIME")]
        public DateTime RegistrationDate { get; set; }
        [TsmDatabaseField("REG_ADMIN")]
        public string RegisteringAdmin { get; set; }
        [TsmDatabaseField("LASTSESS_COMMMETH")]
        public string CommunicationMethodLastSession { get; set; }
        [TsmDatabaseField("LASTSESS_RECVD")]
        public decimal BytesReceivedLastSession { get; set; }
        [TsmDatabaseField("LASTSESS_SENT")]
        public decimal BytesSendLastSession { get; set; }
        [TsmDatabaseField("LASTSESS_DURATION")]
        public float DurationOfLastSession { get; set; }
        [TsmDatabaseField("LASTSESS_IDLEWAIT")]
        public float IdleWaitLastSession { get; set; }
        [TsmDatabaseField("LASTSESS_COMMWAIT")]
        public float CommunicationWaitLastSession { get; set; }
        [TsmDatabaseField("LASTSESS_MEDIAWAIT")]
        public float MediaWaitLastSession { get; set; }
        [TsmDatabaseField("PWSET_TIME")]
        public DateTime PasswordSetDate { get; set; }
        [TsmDatabaseField("INVALID_PW_COUNT")]
        public int InvalidSignOnCount { get; set; }
    }
}
