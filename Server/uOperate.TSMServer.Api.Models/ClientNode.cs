using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
NODES	NODE_NAME	    1	A	    VARCHAR	64	0	FALSE	Node Name                                                                       
NODES	PLATFORM_NAME			    VARCHAR	16	0	TRUE	Platform                                                                        
NODES	DOMAIN_NAME			        VARCHAR	30	0	FALSE	Policy Domain Name                                                              
NODES	PWSET_TIME			        TIMESTAMP	0	0	FALSE	Password Set Date/Time                                                          
NODES	INVALID_PW_COUNT			SMALLINT	0	0	FALSE	Invalid Sign-on Count                                                           
NODES	CONTACT			            VARCHAR	255	0	TRUE	Contact                                                                         
NODES	COMPRESSION			        ENUMERATED(COMPRESSTYPE)	6	0	FALSE	Compression                                                                     
NODES	ARCHDELETE			        ENUMERATED(YESNO_TYPE)	9	0	FALSE	Archive Delete Allowed?                                                         
NODES	BACKDELETE			        ENUMERATED(YESNO_TYPE)	9	0	FALSE	Backup Delete Allowed?                                                          
NODES	LOCKED			            ENUMERATED(YESNO_TYPE)	9	0	FALSE	Locked?                                                                         
NODES	LASTACC_TIME			    TIMESTAMP	0	0	FALSE	Last Access Date/Time                                                           
NODES	REG_TIME			        TIMESTAMP	0	0	FALSE	Registration Date/Time                                                          
NODES	REG_ADMIN			        VARCHAR	64	0	FALSE	Registering Administrator                                                       
NODES	LASTSESS_COMMMETH			VARCHAR	8	0	TRUE	Last Communication Method Used                                                  
NODES	LASTSESS_RECVD	    		DECIMAL	18	0	FALSE	Bytes Received Last Session                                                     
NODES	LASTSESS_SENT			    DECIMAL	18	0	FALSE	Bytes Sent Last Session                                                         
NODES	LASTSESS_DURATION			FLOAT	0	0	FALSE	Duration of Last Session                                                        
NODES	LASTSESS_IDLEWAIT			FLOAT	0	0	FALSE	Idle Wait Last Session                                                          
NODES	LASTSESS_COMMWAIT			FLOAT	0	0	FALSE	Comm. Wait Last Session                                                         
NODES	LASTSESS_MEDIAWAIT			FLOAT	0	0	FALSE	Media Wait Last Session                                                         
NODES	CLIENT_VERSION			    SMALLINT	0	0	FALSE	Client Version                                                                  
NODES	CLIENT_RELEASE			    SMALLINT	0	0	FALSE	Client Release                                                                  
NODES	CLIENT_LEVEL			    SMALLINT	0	0	FALSE	Client Level                                                                    
NODES	CLIENT_SUBLEVEL			    SMALLINT	0	0	FALSE	Client Sub-level                                                                
NODES	CLIENT_OS_LEVEL			    VARCHAR	20	0	FALSE	Client OS Level                                                                 
NODES	OPTION_SET			        VARCHAR	64	0	TRUE	Optionset                                                                       
NODES	AGGREGATION			        ENUMERATED(YESNO_TYPE)	9	0	TRUE	Aggregated?                                                                     
NODES	URL			                VARCHAR	200	0	TRUE	URL                                                                             
NODES	NODETYPE			        VARCHAR	8	0	FALSE	Node Type                                                                       
NODES	PASSEXP			            INTEGER	0	0	FALSE	Password Expiration Period                                                      
NODES	KEEP_MP			            ENUMERATED(YESNO_TYPE)	9	0	TRUE	Keep Mount Point?                                                               
NODES	MAX_MP_ALLOWED			    INTEGER	0	0	FALSE	Maximum Mount Points Allowed                                                    
NODES	AUTO_FS_RENAME			    ENUMERATED(FSRENAMETYPE)	6	0	FALSE	Auto Filespace Rename                                                           
NODES	VALIDATEPROTOCOL			VARCHAR	8	0	FALSE	Validate Protocol                                                               
NODES	TCP_NAME			        VARCHAR	64	0	TRUE	TCP/IP Name                                                                     
NODES	TCP_ADDRESS			        VARCHAR	64	0	TRUE	TCP/IP Address                                                                  
NODES	GUID			            VARCHAR	48	0	TRUE	Globally Unique ID                                                              
NODES	TXNGROUPMAX			        INTEGER	0	0	FALSE	Transaction Group Max                                                           
NODES	DATAWRITEPATH			    VARCHAR	12	0	TRUE	Data Write Path                                                                 
NODES	DATAREADPATH			    VARCHAR	12	0	TRUE	Data Read Path                                                                  
NODES	SESSION_INITIATION			VARCHAR	255	0	TRUE	Session Initiation                                                              
NODES	CLIENT_HLA			        VARCHAR	64	0	FALSE	HLADDRESS                                                                       
NODES	CLIENT_LLA			        VARCHAR	64	0	FALSE	LLADDRESS                                                                       
NODES	COLLOCGROUP_NAME			VARCHAR	30	0	FALSE	Collocation Group Name                                                          
NODES	PROXY_TARGET			    VARCHAR	512	0	FALSE	Proxynode Target                                                                
NODES	PROXY_AGENT			        VARCHAR	512	0	FALSE	Proxynode Agent                                                                 
NODES	EMAIL_ADDRESS			    VARCHAR	512	0	FALSE	Email Address                                                                   
     */
    [TsmDatabaseTable("NODES")]
    public class ClientNode : ConnectedComputer {
        [TsmDatabaseField("NODE_NAME", IsPrimaryKey = true)]
        public string NodeName { get; set; }
        [TsmDatabaseField("PLATFORM_NAME")]
        public string PlatformName { get; set; }
        [TsmDatabaseField("DOMAIN_NAME")]
        public string DomainName { get; set; }
        [TsmDatabaseField("CONTACT")]
        public string Contact { get; set; }
        [TsmDatabaseField("BACKDELETE")]
        public string BackupDeleteAllowed { get; set; }
        [TsmDatabaseField("CLIENT_VERSION")]
        public int ClientVersion { get; set; }
        [TsmDatabaseField("CLIENT_RELEASE")]
        public int ClientRelease { get; set; }
        [TsmDatabaseField("CLIENT_LEVEL")]
        public int ClientLevel { get; set; }
        [TsmDatabaseField("CLIENT_SUBLEVEL")]
        public int ClientSubLevel { get; set; }
        [TsmDatabaseField("CLIENT_OS_LEVEL")]
        public string ClientOSLevel { get; set; }
        [TsmDatabaseField("OPTION_SET")]
        public string OptionSet { get; set; }
        [TsmDatabaseField("AGGREGATION")]
        public string Aggregation { get; set; }
        [TsmDatabaseField("NODETYPE")]
        public string NodeType { get; set; }
        [TsmDatabaseField("PASSEXP")]
        public int PasswordExpirationPeriod { get; set; }
        [TsmDatabaseField("KEEP_MP")]
        public string KeepMountPoint { get; set; }
        [TsmDatabaseField("MAX_MP_ALLOWED")]
        public int MaximumMountPointsAllowed { get; set; }
        [TsmDatabaseField("AUTO_FS_RENAME")]
        public string AutoFilespaceRename { get; set; }
        [TsmDatabaseField("VALIDATEPROTOCOL")]
        public string ValidateProtocol { get; set; }
        [TsmDatabaseField("TCP_NAME")]
        public string TcpName { get; set; }
        [TsmDatabaseField("TCP_ADDRESS")]
        public string TcpAddress { get; set; }
        [TsmDatabaseField("GUID")]
        public string Guid { get; set; }
        [TsmDatabaseField("TXNGROUPMAX")]
        public int TransactionGroupMax { get; set; }
        [TsmDatabaseField("DATAWRITEPATH")]
        public string DataWritePath { get; set; }
        [TsmDatabaseField("DATAREADPATH")]
        public string DataReadPath { get; set; }
        [TsmDatabaseField("SESSION_INITIATION")]
        public string SessionInitiation { get; set; }
        [TsmDatabaseField("COLLOCGROUP_NAME")]
        public string CollocationGroupName { get; set; }
        [TsmDatabaseField("PROXY_TARGET")]
        public string ProxyNodeTarget { get; set; }
        [TsmDatabaseField("PROXY_AGENT")]
        public string ProxyNodeAgent { get; set; }
        [TsmDatabaseField("EMAIL_ADDRESS")]
        public string EmailAddress { get; set; }

        public ClientNode() {
            this.OperationItemType = OperationItemType.ClientNode;
        }
    }
}