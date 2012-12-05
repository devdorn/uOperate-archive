using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
SERVERS	SERVER_NAME	1	A	VARCHAR	64	0	FALSE	Server Name                                                                     
SERVERS	COMMMETH			VARCHAR	8	0	TRUE	Comm. Method                                                                    
SERVERS	HL_ADDRESS			VARCHAR	200	0	FALSE	High-level Address                                                              
SERVERS	LL_ADDRESS			VARCHAR	20	0	FALSE	Low-level Address                                                               
SERVERS	DESCRIPTION			VARCHAR	200	0	FALSE	Description                                                                     
SERVERS	ALLOWREPLACE		ENUMERATED(YESNO_TYPE)	9	0	FALSE	Allow Replacement                                                               
SERVERS	NODE_NAME			VARCHAR	64	0	FALSE	Node Name                                                                       
SERVERS	LASTACC_TIME		TIMESTAMP	0	0	FALSE	Last Access Date/Time                                                           
SERVERS	LOCKED			    ENUMERATED(YESNO_TYPE)	9	0	FALSE	Locked?                                                                         
SERVERS	COMPRESSION			ENUMERATED(COMPRESSTYPE)	6	0	FALSE	Compression                                                                     
SERVERS	ARCHDELETE			ENUMERATED(YESNO_TYPE)	9	0	FALSE	Archive Delete Allowed?                                                         
SERVERS	URL			        VARCHAR	200	0	TRUE	URL                                                                             
SERVERS	REG_TIME			TIMESTAMP	0	0	FALSE	Registration Date/Time                                                          
SERVERS	REG_ADMIN			VARCHAR	64	0	FALSE	Registering Administrator                                                       
SERVERS	LASTSESS_RECVD		DECIMAL	18	0	FALSE	Bytes Received Last Session                                                     
SERVERS	LASTSESS_SENT		DECIMAL	18	0	FALSE	Bytes Sent Last Session                                                         
SERVERS	LASTSESS_DURATION	INTEGER	0	0	FALSE	Duration of Last Session                                                        
SERVERS	LASTSESS_IDLEWAIT	INTEGER	0	0	FALSE	Pct. Idle Wait Last Session                                                     
SERVERS	LASTSESS_COMMWAIT	INTEGER	0	0	FALSE	Pct. Comm. Wait Last Session                                                    
SERVERS	LASTSESS_MEDIAWAIT	INTEGER	0	0	FALSE	Pct. Media Wait Last Session                                                    
SERVERS	GRACE_DEL_PERIOD	INTEGER	0	0	FALSE	Grace Deletion Period                                                           
SERVERS	PROFILE			    VARCHAR	500	0	TRUE	Managing profile                                                                
SERVERS	SERVER_PWD_SET		VARCHAR	10	0	FALSE	Server Password Set                                                             
SERVERS	SERVER_PWSET_TIME	TIMESTAMP	0	0	FALSE	Server Password Set Date/Time                                                   
SERVERS	SERVER_INVALID_PWC	SMALLINT	0	0	FALSE	Invalid Sign-on Count for Server                                                
SERVERS	VVNODE_PWD_SET		VARCHAR	10	0	FALSE	Virtual Volume Password Set                                                     
SERVERS	VVNODE_PWSET_TIME	TIMESTAMP	0	0	FALSE	Virtual Volume Password Set Date/Time                                           
SERVERS	VVNODE_INVALID_PWC	SMALLINT	0	0	FALSE	Invalid Sign-on Count for Virtual Volume Node                                   
SERVERS	VALIDATEPROTOCOL	VARCHAR	8	0	FALSE	Validate Protocol                                                               
     */
    public class ConnectedServer : BaseOperationItem {
        public string ServerName { get; set; }
        public string Description { get; set; }
        public YesNoType AllowReplacement { get; set; }
        public int GraceDeletionPeriod { get; set; }
        public string Profile { get; set; }
        public string ServerPasswordSet { get; set; }
        public string VirtualVolumePasswordSet { get; set; }
        public DateTime VirtualVolumePasswordSetDate { get; set; }
        public byte VirtualVolumeInvalidSignOnCount { get; set; }
        public string ValidateProtocol { get; set; }

        /* shared Properties with ClientNode (just in case, we want to make a "base class")*/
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
        /* shared Properties with ClientNode (just in case, we want to make a "base class")*/

    }
}