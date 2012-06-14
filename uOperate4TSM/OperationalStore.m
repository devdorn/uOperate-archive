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
        [drive setLibraryName:[self stringWithString:@"A_Library Name" andCounter:10 * i]];
        [drive setDriveName:[self stringWithString:@"B_Drive Name" andCounter:20 * i]];
        [drive setDeviceType:[self stringWithString:@"C_Device Typ" andCounter:30 * i]];
        [drive setElementId:[self stringWithString:@"D_Element Id" andCounter:40 * i]];
        [drive setAcsDriveId:[self stringWithString:@"E_Acs Drive Id" andCounter:50 * i]];
        [drive setDriveSerial:[self stringWithString:@"F_Drive Serial" andCounter:60 * i]];
        [drive setDriveState:[self stringWithString:@"G_Drive State" andCounter:70 * i]];
        
        // Rest
        [drive setReadFormats:[self stringWithString:@"H_Read Formats" andCounter:80 * i]];
        [drive setWriteFormats:[self stringWithString:@"I_Write Formats" andCounter:90 * i]];
        [drive setElementId:[self stringWithString:@"J_Element Id" andCounter:100 * i]];
        [drive setAllocatedTo:[self stringWithString:@"K_Allocated to" andCounter:110 * i]];
        [drive setLastUpdateBy:[self stringWithString:@"L_Last Updated by" andCounter:120 *i]];
        [drive setLastUpdate:[NSDate date]];        
        [drive setCleaningFrequency:[self stringWithString:@"M_Cleaning Frequency" andCounter:130 * i]];        
        [drive setVolumeName:[self stringWithString:@"N_Volume Name" andCounter:140 * i]];
        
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
    for (int i = 0; i < 10; i++) {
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
        
        [server addObject:newServer];
    }

    return server;
}

+ (Server *)serverWithName:(NSString *)serverName fromDataSource:(NSArray *)dataSource{
    
    for (Server *server in dataSource) {
        if ([[server serverName] isEqualToString:serverName]) {
            return server;
        }
    }
    return nil;
}

/*********** END DUMMY DATA ************/

@end
