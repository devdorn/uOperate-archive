//
//  URWOperationalStore.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationalStore.h"
#import "Server.h"
#import "Drive.h"

@implementation OperationalStore
@synthesize localServer = _localServer;

+ (OperationalStore *)sharedStore {
    static OperationalStore *operationalStore = nil;
    if (!operationalStore) {
        operationalStore = [[OperationalStore alloc] init];
        [operationalStore setLocalServer:[operationalStore fetchLocalServerList]];
    }
    return operationalStore;
}

- (NSMutableArray *)fetchLocalServerList {    
    // Dummy!
    // TODO: get the User configured List
    return [self fetchServerList];
}

- (NSMutableArray *)fetchServerList {    
    // gets all available server from the webservice
   // NSMutableArray *server = [[NSMutableArray alloc]init];

    // Some random values
    return [self fetchDummyServerData];
}

- (NSMutableArray *)fetchDrivesForServer:(Server *)server {
    NSMutableArray *driveList = [[NSMutableArray alloc]init];
    for (int i = 0; i < 200; i++) {
        Drive *drive = [[Drive alloc] init];
        // List
        [drive setLibraryName:[self stringWithString:@"Library Name" andCounter:i]];
        [drive setDriveName:[self stringWithString:@"Drive Name" andCounter:i]];
        [drive setDeviceType:[self stringWithString:@"Device Typ" andCounter:i]];
        [drive setElementId:[self stringWithString:@"Element Id" andCounter:i]];
        [drive setAcsDriveId:[self stringWithString:@"Acs Drive Id" andCounter:i]];
        [drive setDriveSerial:[self stringWithString:@"Drive Serial" andCounter:i]];
        [drive setDriveState:[self stringWithString:@"Drive State" andCounter:i]];
        
        // Rest
        [drive setReadFormats:[self stringWithString:@"Read Formats" andCounter:i]];
        [drive setWriteFormats:[self stringWithString:@"Write Formats" andCounter:i]];
        [drive setElementId:[self stringWithString:@"Element Id" andCounter:i]];
    //    [drive setAllocatedTo:[self stringWithString:@"Allocated to" andCounter:i]];
        [drive setLastUpdateBy:[self stringWithString:@"Last Updated by" andCounter:i]];
        [drive setLastUpdate:[NSDate date]];        
        [drive setCleaningFrequency:[self stringWithString:@"Cleaning Frequency" andCounter:i]];        
        [drive setVolumeName:[self stringWithString:@"Volume Name" andCounter:i]];
        
        if (i % 3 == 0) {
            [drive setOnline:YES];        
        }else {
            [drive setOnline:NO];        
        }
        [driveList addObject:drive];
    }
    
    return driveList;
}

- (NSString *)stringWithString:(NSString *)string andCounter:(int)counter {
   return [NSString stringWithFormat:[string stringByAppendingString:@" %d"], counter];
}

/*********** DUMMY DATA ************/
- (NSMutableArray *)fetchDummyServerData {
    // Dummy data
    // TODO: delete and get real Data!
    NSMutableArray *server = [[NSMutableArray alloc]init];
    for (int i = 0; i < 100; i++) {
        Server *newServer = [[Server alloc]init];
        [newServer setServerName:[NSString stringWithFormat:@"Server %d", i]];
        [newServer setHostName:[NSString stringWithFormat:@"Host_%d", i]];
        
        if(i % 2 == 0){
            int randomServerRole = arc4random() %4;
            if (randomServerRole > 3 || randomServerRole <= 0) randomServerRole = 1;
            
            [newServer setRoles:[NSArray arrayWithObjects:[NSNumber numberWithInt:randomServerRole], nil]];
        }else {
            [newServer setRoles:[NSArray arrayWithObjects:
                                 [NSNumber numberWithInt:ServerRoleConfigurationManager],
                                 [NSNumber numberWithInt:ServerRoleEventServer],
                                 [NSNumber numberWithInt:ServerRoleLibraryManager], nil]];
        }
        
        if (i % 1 == 0) {
            [newServer setStatus:ServerStatusOK];        
        }
        
        if (i % 2 == 0) {
            [newServer setStatus:ServerStatusWarning];        
        }

        if (i % 3 == 0) {
               [newServer setStatus:ServerStatusError];        
        }

        if (i % 4 == 0) {
            [newServer setStatus:ServerStatusUndefined];        
        }

        
        [server addObject:newServer];
    }

    return server;
}
/*********** END DUMMY DATA ************/

@end
