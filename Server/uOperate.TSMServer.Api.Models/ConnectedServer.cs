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
    [TsmDatabaseTable("SERVERS")]
    public class ConnectedServer : ConnectedComputer {
        [TsmFieldContext("SERVER_NAME", IsPrimaryKey = true)]
        public string ServerName { get; set; }
        [TsmFieldContext("DESCRIPTION")]
        public string Description { get; set; }
        [TsmFieldContext("ALLOWREPLACE")]
        public string AllowReplacement { get; set; }
        [TsmFieldContext("NODE_NAME")]
        public string NodeName { get; set; }
        [TsmFieldContext("GRACE_DEL_PERIOD")]
        public int GraceDeletionPeriod { get; set; }
        [TsmFieldContext("PROFILE")]
        public string Profile { get; set; }
        [TsmFieldContext("SERVER_PWD_SET")]
        public string ServerPasswordSet { get; set; }
        [TsmFieldContext("VVNODE_PWD_SET")]
        public string VirtualVolumePasswordSet { get; set; }
        [TsmFieldContext("VVNODE_PWSET_TIME")]
        public DateTime VirtualVolumePasswordSetDate { get; set; }
        [TsmFieldContext("VVNODE_INVALID_PWC")]
        public int VirtualVolumeInvalidSignOnCount { get; set; }
        [TsmFieldContext("VALIDATEPROTOCOL")]
        public string ValidateProtocol { get; set; }

        public List<GroupMember> GroupMember { get; set; }

        public ConnectedServer() {
            this.OperationItemType = OperationItemType.ConnectedServer;
        }
    }
}