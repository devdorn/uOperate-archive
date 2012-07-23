//
//  URWOperationalStore.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationsStore.h"
#import "Server.h"
#import "Drive.h"
#import "Library.h"
#import "LibraryVolume.h"

@implementation OperationsStore
@synthesize localServer = _localServer;

+ (OperationsStore *)sharedStore {
    static OperationsStore *operationalStore = nil;
    if (!operationalStore) {
        operationalStore = [[super allocWithZone:NULL] init];
        [operationalStore setLocalServer:[operationalStore fetchLocalServerList]];
    }
    return operationalStore;
}

// Apple suggestion for singleton
+ (id)allocWithZone:(NSZone *)zone {
    return [self sharedStore];
}

// we don't want to generate multiple copies of the singleton.
- (id)copyWithZone:(NSZone *)zone {
    return self;
}

- (NSMutableArray *)localServer {
    return [self fetchLocalServerList];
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

- (NSMutableArray *)fetchLibraryVolumesForLibrary:(Library *)library {
    NSMutableArray *result = [[NSMutableArray alloc]init];
    for (int i = 0; i < 100 ; i++) {
        LibraryVolume *libVol = [[LibraryVolume alloc] init];
        [libVol setCleaningsLeft:i];
        [libVol setDevType:[self stringWithString:@"Device Type" andCounter:10 * i]];
        [libVol setHomeElement:i];
        [libVol setLastUse:[self stringWithString:@"Last Use" andCounter:10 * i]];
        [libVol setLibraryName:[self stringWithString:@"Library Name" andCounter:10 * i]];
        [libVol setMediaType:[self stringWithString:@"Media Type" andCounter:10 * i]];        
        if (i % 2 == 0) {
            [libVol setOwner:[self stringWithString:@"Server " andCounter:10 * i]];                
        } else {
            [libVol setOwner:[self stringWithString:@"Owner" andCounter:10 * i]];                
        }

        if (i % 2 == 0) {
            [libVol setStatus:@"private"];                
        } else {
            [libVol setStatus:@"scratch"];                
        }
        
        [libVol setVolumeName:[self stringWithString:@"Volume Name" andCounter:10 * i]];                
        
        libVol.library = library;
        [result addObject:libVol];
    }
    
    return result;
}

// TBD!!
- (NSMutableArray *)filterLibraryVolumes:(NSArray *)libraryVolumes withStatus:(NSString *)status owner:(NSString *)owner andVolumeName:(NSString *)volumeName {
    // regex
    //predicate = [NSPredicate predicateWithFormat:@"dummy MATCHES '.*(iPhone|iPad).*'"];
    
    NSMutableArray *subpredicates = [[NSMutableArray alloc] init];
    
    if (status) {
        [subpredicates addObject: [NSPredicate predicateWithFormat:@"status CONTAINS[c] %@", status]];
    }

    if (owner) {
        [subpredicates addObject:[NSPredicate predicateWithFormat:@"owner CONTAINS[c] %@", owner]];
    }
    
    if (volumeName) {
       [subpredicates addObject:[NSPredicate predicateWithFormat:@"(volumeName CONTAINS[c] %@) OR (volumeName MATCHES '%@')", volumeName, volumeName]];
    }
    
    NSMutableArray *result;
    
    if (subpredicates.count) {
        NSPredicate *filter = [NSCompoundPredicate orPredicateWithSubpredicates:subpredicates];
        result =  [[libraryVolumes filteredArrayUsingPredicate:filter] mutableCopy];
    } else {
        result =  [libraryVolumes mutableCopy];
    }
    
    return result;
}

- (NSMutableArray *)fetchDrivesForServer:(Server *)server {
    NSMutableArray *result = [[NSMutableArray alloc]init];
    for (int i = 0; i < 200; i++) {
        Drive *drive = [[Drive alloc] init];
        // list
        [drive setLibraryName:[self stringWithString:@"A_Library Name" andCounter:10 * i]];
        [drive setDriveName:[self stringWithString:@"B_Drive Name" andCounter:20 * i]];
        [drive setDeviceType:[self stringWithString:@"C_Device Typ" andCounter:30 * i]];
        [drive setElementId:[self stringWithString:@"D_Element Id" andCounter:40 * i]];
        [drive setAcsDriveId:[self stringWithString:@"E_Acs Drive Id" andCounter:50 * i]];
        [drive setDriveSerial:[self stringWithString:@"F_Drive Serial" andCounter:60 * i]];
        [drive setDriveState:[self stringWithString:@"G_Drive State" andCounter:70 * i]];
        
        // rest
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
        drive.server = server;
        
        [result addObject:drive];
    }
    return result;
}

- (NSMutableArray *)fetchLibrariesForServer:(Server *)server {
    NSMutableArray *result = [[NSMutableArray alloc]init];
    for (int i = 0; i < 50; i++) {
        Library *library = [[Library alloc] init];
        // list
        [library setLibraryName:[self stringWithString:@"Library Name" andCounter:10 * i]];
        if (i % 2 == 0) {
            [library setLibraryType:@"SCSI"];
        } else {
            [library setLibraryType:@"ACSLS"];
        }
        [library setPrimaryLibMgr:[self stringWithString:@"Primary Mgr" andCounter:40 * i]];
        [library setExternalMgr:[self stringWithString:@"External Mgr" andCounter:30 * i]];
        [library setLibrarySerial:[self stringWithString:@"Library Serial" andCounter:50 * i]];
        
        // rest
        [library setAcsId:(10 * i)];
        [library setPrivateCategory:(20 * i)];
        [library setScratchCategory:(30 * i)];
        [library setWormscratchCat:(40 * i)];
        [library setWWNNumber:[self stringWithString:@"WWN" andCounter:50 * i]];
        [library setAutolabel:[self stringWithString:@"Autolabel" andCounter:50 * i]];
        
        if (i % 3 == 0) {
            [library setShared:YES];        
            [library setLanFree:NO];        
            [library setObeyMountRetention:YES];
            [library setRelabelScratch:YES];
        } else {
            [library setShared:NO];        
            [library setLanFree:YES];
            [library setObeyMountRetention:NO];             
            [library setRelabelScratch:NO];
        }

        [library setLastUpdateBy:[self stringWithString:@"Last Updated by" andCounter:120 *i]];
        [library setLastUpdate:[NSDate date]];        

        library.server = server;
        
        [result addObject:library];
    }
    
    return result;
}

- (NSString *)stringWithString:(NSString *)string andCounter:(int)counter {
   return [NSString stringWithFormat:[string stringByAppendingString:@" %d"], counter];
}

- (NSMutableArray *)searchForServerWithServerName:(NSString *)serverName {
    // decide, where to filter / search: Server or Client?
    NSArray *serverList = [self fetchServerList];
    return [[Common filterArray:serverList withKey:@"serverName" containsValue:serverName] mutableCopy];
}

/*********** DUMMY DATA ************/
- (NSMutableArray *)fetchDummyServerData {
    // Dummy data
    // TODO: delete and get real Data!
    NSMutableArray *serverList = [[NSMutableArray alloc]init];
    for (int i = 0; i < 15; i++) {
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
        
        [newServer setVersion:@"10"];
        [serverList addObject:newServer];
    }

    return serverList;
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
