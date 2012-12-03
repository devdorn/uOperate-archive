using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace UOperate.TSMServer.Api.Models {
    /*
PATHS	SOURCE_NAME	1	D	VARCHAR	64	0	FALSE	Source Name                                                                     
PATHS	SOURCE_TYPE	2	A	VARCHAR	15	0	FALSE	Source Type                                                                     
PATHS	DESTINATION_NAME	3	A	VARCHAR	129	0	FALSE	Destination Name                                                                
PATHS	DESTINATION_TYPE	4	A	VARCHAR	15	0	FALSE	Destination Type                                                                
PATHS	LIBRARY_NAME			VARCHAR	64	0	TRUE	Library                                                                         
PATHS	NODE_NAME			VARCHAR	64	0	TRUE	Node Name                                                                       
PATHS	DEVICE			VARCHAR	64	0	TRUE	Device                                                                          
PATHS	EXTERNAL_MANAGER			VARCHAR	1024	0	FALSE	External Manager                                                                
PATHS	LUN			VARCHAR	24	0	TRUE	LUN                                                                             
PATHS	INITIATOR_ID			INTEGER	0	0	FALSE	Initiator                                                                       
PATHS	DIRECTORY			VARCHAR	128	0	TRUE	Directory                                                                       
PATHS	ONLINE			VARCHAR	40	0	FALSE	On-Line                                                                         
PATHS	LAST_UPDATE_BY			VARCHAR	64	0	FALSE	Last Update by (administrator)                                                  
PATHS	LAST_UPDATE			TIMESTAMP	0	0	FALSE	Last Update Date/Time                                                           
     */
    public class Path : BaseOperationItem {
    }
}