using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace uOperate.TSMServer.Api.Models {
    /*
TABNAME	    COLNAME	    IDX_KEYSEQ	IDX_ORDER	TYPENAME	L	S	NULLS	REMARKS
SESSIONS	SESSION_ID	1	A	INTEGER	0	0	FALSE	Sess Number                                                                     
SESSIONS	START_TIME			TIMESTAMP	0	0	FALSE	Start Date/Time                                                                 
SESSIONS	COMMMETHOD			VARCHAR	30	0	FALSE	Comm. Method                                                                    
SESSIONS	STATE			    VARCHAR	30	0	FALSE	Sess State                                                                      
SESSIONS	WAIT_SECONDS		INTEGER	0	0	FALSE	Wait Time                                                                       
SESSIONS	BYTES_SENT			DECIMAL	18	0	FALSE	Bytes Sent                                                                      
SESSIONS	BYTES_RECEIVED		DECIMAL	18	0	FALSE	Bytes Recvd                                                                     
SESSIONS	SESSION_TYPE		VARCHAR	20	0	FALSE	Sess Type                                                                       
SESSIONS	CLIENT_PLATFORM		VARCHAR	20	0	FALSE	Platform                                                                        
SESSIONS	CLIENT_NAME			VARCHAR	64	0	FALSE	Client Name                                                                     
SESSIONS	OWNER_NAME			VARCHAR	30	0	TRUE	User Name                                                                       
SESSIONS	MOUNT_POINT_WAIT	VARCHAR	1024	0	TRUE	Waiting for mount point(s)                                                      
SESSIONS	INPUT_MOUNT_WAIT	VARCHAR	1024	0	TRUE	Waiting for mount of input volume(s)                                            
SESSIONS	INPUT_VOL_WAIT		VARCHAR	1024	0	TRUE	Waiting for input volume(s)                                                     
SESSIONS	INPUT_VOL_ACCESS	VARCHAR	1024	0	TRUE	Waiting for mount of input volume(s)                                            
SESSIONS	OUTPUT_MOUNT_WAIT	VARCHAR	1024	0	TRUE	Waiting for mount of output volume(s)                                           
SESSIONS	OUTPUT_VOL_WAIT		VARCHAR	1024	0	TRUE	Waiting for output volume(s)                                                    
SESSIONS	OUTPUT_VOL_ACCESS	VARCHAR	1024	0	TRUE	Current output volume(s)                                                        
SESSIONS	LAST_VERB			VARCHAR	30	0	TRUE	Last Verb                                                                       
SESSIONS	VERB_STATE			VARCHAR	20	0	TRUE	Verb State                                                                      
     */
    [TsmDatabaseTable("SESSIONS")]
    public class TsmSession : BaseOperationItem {
        [TsmFieldContext("SESSION_ID", IsPrimaryKey = true)]
        public int SessionId { get; set; }
        [TsmFieldContext("START_TIME")]
        public DateTime StartDate { get; set; }
        [TsmFieldContext("COMMMETHOD")]
        public string CommunicationMethod { get; set; }
        [TsmFieldContext("STATE")]
        public string SessionState { get; set; }
        [TsmFieldContext("WAIT_SECONDS")]
        public int WaitTime { get; set; }
        [TsmFieldContext("BYTES_SENT")]
        public decimal BytesSent { get; set; }
        [TsmFieldContext("BYTES_RECEIVED")]
        public decimal BytesReceived { get; set; }
        [TsmFieldContext("SESSION_TYPE")]
        public string SessionType { get; set; }
        [TsmFieldContext("CLIENT_PLATFORM")]
        public string ClientPlatform { get; set; }
        [TsmFieldContext("CLIENT_NAME")]
        public string ClientName { get; set; }
        [TsmFieldContext("OWNER_NAME")]
        public string OwnerName { get; set; }
        [TsmFieldContext("MOUNT_POINT_WAIT")]
        public string MountPointWait { get; set; }
        [TsmFieldContext("INPUT_MOUNT_WAIT")]
        public string InputMountWait { get; set; }
        [TsmFieldContext("INPUT_VOL_WAIT")]
        public string InputVolWait { get; set; }
        [TsmFieldContext("INPUT_VOL_ACCESS")]
        public string InputVolAccess { get; set; }
        [TsmFieldContext("OUTPUT_MOUNT_WAIT")]
        public string OutputMountWait { get; set; }
        [TsmFieldContext("OUTPUT_VOL_WAIT")]
        public string OutputVolWait { get; set; }
        [TsmFieldContext("OUTPUT_VOL_ACCESS")]
        public string OutputVolAccess { get; set; }
        [TsmFieldContext("LAST_VERB")]
        public string LastVerb { get; set; }
        [TsmFieldContext("VERB_STATE")]
        public string VerbState { get; set; }

        public TsmSession() {
            this.OperationItemType = OperationItemType.TsmSession;
        }
    }
}