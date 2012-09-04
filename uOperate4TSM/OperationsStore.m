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
#import "SettingsStoreUserDefaults.h"
#import "ObjectMappings.h"

#define klocalServerList @"LoacelServerList"

#define BaseUrl @"https://devdorn/api/"
#define kAccessTokenHeader @"X-uOperate-AccessToken"
#define kAccessToken @"AccessToken"

@implementation OperationsStore

+ (OperationsStore *)sharedStore {
    static OperationsStore *operationalStore = nil;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        operationalStore = [[super allocWithZone:NULL] init];
        [operationalStore initObjectMappings];
    });
    return operationalStore;
}

- (RKObjectManager *)objectManager {
    if (![RKObjectManager sharedManager]) {
        // TODO: delete DEBUG code
        RKLogConfigureByName("RestKit/Network", RKLogLevelDebug);
        //    RKLogConfigureByName("RestKit/ObjectMapping", RKLogLevelDebug);
        
        // BasUrl: get from Settings"
        NSURL *baseUrl = [NSURL URLWithString:BaseUrl];
        RKObjectManager *objectManager = [[RKObjectManager alloc] initWithBaseURL:[RKURL URLWithBaseURL:baseUrl]];
        objectManager.requestQueue.showsNetworkActivityIndicatorWhenBusy = YES;

        // for Servervalidation SSL we need the ca-cert
        RKClient *client =  objectManager.client;

        // DUMMY, if we don't have ca cert
        //client.disableCertificateValidation = YES;
        // see: https://github.com/RestKit/RestKit/pull/131
        // assumes that the CA cert has been exported to a DER-encoded X.509 .cer file in the app's bundle
        NSData* certData = [NSData dataWithContentsOfFile:[[NSBundle mainBundle] pathForResource:@"devdornCA" ofType:@"der"]];
        if([certData length]) {
            SecCertificateRef cert = SecCertificateCreateWithData(NULL, (__bridge CFDataRef)certData);
            if(cert != NULL) {
                [client addRootCertificate:cert];
                CFRelease(cert);
            }
        }
        return objectManager;
    } else {
        return [RKObjectManager sharedManager];
    }
}

// Apple suggestion for singleton
+ (id)allocWithZone:(NSZone *)zone {
    return [self sharedStore];
}

// we don't want to generate multiple copies of the singleton.
- (id)copyWithZone:(NSZone *)zone {
    return self;
}

- (void)initObjectMappings {
    XLog();
    [self.objectManager.mappingProvider setMapping:ServerMappings.RKObjectMapping forKeyPath:@""];
}

- (void)loadServersWithBlock:(void (^)(id data, NSError * error))block {
    XLog();
    [self loadObjectsAtResourcePath:@"/servers" usingBlock:block];
}

- (BOOL)isServerTrusted:(SecTrustRef)trust withAdditionalRootCertificates:(NSSet *) additionalRootCertificates
{
    BOOL proceed = NO;
    for (id  cert in additionalRootCertificates) {
        XLog(@"cert %@", cert);
    }
    
    if ([additionalRootCertificates count] > 0) {
        CFArrayRef rootCerts = (__bridge CFArrayRef)[additionalRootCertificates allObjects];
        SecTrustResultType result;
        OSStatus returnCode;
        
        if (rootCerts && CFArrayGetCount(rootCerts)) {
            // this could fail, but the trust evaluation will proceed (it's likely to fail, of course)
            SecTrustSetAnchorCertificates(trust, rootCerts);
        }
        
        returnCode = SecTrustEvaluate(trust, &result);
        
        if (returnCode == errSecSuccess) {
            proceed = (result == kSecTrustResultProceed || result == kSecTrustResultConfirm || result == kSecTrustResultUnspecified);
            if (result == kSecTrustResultRecoverableTrustFailure) {
                // TODO: should try to recover here
                // call SecTrustGetCssmResult() for more information about the failure
            }
        }
    }
    
    return proceed;
}


- (void)loadObjectsAtResourcePath:(NSString *)ressourcePath usingBlock:(void (^)(id data, NSError * error))block {
    [self.objectManager loadObjectsAtResourcePath:ressourcePath usingBlock:^(RKObjectLoader *loader) {
        
        loader.customAuthChallengeHandling = YES;
//        loader.disableCertificateValidation = YES;
        
        __block BOOL needsAuthentication = NO;
    
        NSString *token = [[SettingsStoreUserDefaults sharedStore] objectForKey:kAccessToken];
        if (!token) {
            loader.username = @"bdorn";
            loader.password = @"password";
            loader.authenticationType = RKRequestAuthenticationTypeHTTPBasic;
        } else {
            loader.additionalHTTPHeaders = [[NSDictionary alloc] initWithObjectsAndKeys:token,kAccessTokenHeader, nil];
        }

        loader.onCanAuthenticateAgainstProtectionSpace = ^(NSURLProtectionSpace *space) {
            XLog(@"onCanAuthenticateAgainstProtectionSpace : %@", [space authenticationMethod]);
            if ([[space authenticationMethod] isEqualToString:NSURLAuthenticationMethodServerTrust]) {
                // DUMMY Server certificate must be valid! Make sure that CaCert is available!
                // server is using an SSL certificate that the OS can't validate
                // see whether the client settings allow validation here
//                if (loader.disableCertificateValidation || [loader.additionalRootCertificates count] > 0) {
//                    return YES;
//                } else {
//                    return NO;
//                }
                return YES;
            }

            return NO;
        };
        
        loader.onDidReceiveAuthenticationChallenge = ^(NSURLAuthenticationChallenge *challenge) {
            XLog(@"onDidReceiveAuthenticationChallenge : %@", challenge);
            
            // DUMMY!!
//            if([challenge previousFailureCount] == 0) {
//                NSURLProtectionSpace *protectionSpace = [challenge protectionSpace];
//                NSString *authMethod = [protectionSpace authenticationMethod];
//                if(authMethod == NSURLAuthenticationMethodServerTrust ) {
//                    XLog(@"Verifying The Trust");
//                    [[challenge sender] useCredential:[NSURLCredential credentialForTrust:[protectionSpace serverTrust]] forAuthenticationChallenge:challenge];
//                }
//                //        else if(authMethod == NSURLAuthenticationMethodClientCertificate ) {
//                //            XLog(@"Trying Certificate");
//                //            // first try
//                //            NSURLCredential *credential = [self clientCredentialTwo];
//                //            [[challenge sender] useCredential:credential forAuthenticationChallenge:challenge];
//                //        }
//                return;
//            }


            if ([challenge.protectionSpace.authenticationMethod isEqualToString:NSURLAuthenticationMethodServerTrust]) {
                SecTrustRef trust = [[challenge protectionSpace] serverTrust];
                if (loader.disableCertificateValidation ||
                    [self isServerTrusted:trust withAdditionalRootCertificates:loader.additionalRootCertificates]) {
                    [challenge.sender useCredential:[NSURLCredential credentialForTrust:trust] forAuthenticationChallenge:challenge];
                } else {
                    [[challenge sender] cancelAuthenticationChallenge:challenge];
                }
                return;
            }
            
//            if ([challenge previousFailureCount] == 0) {
//                NSURLCredential *newCredential;
//                newCredential = [NSURLCredential credentialWithUser:[NSString stringWithFormat:@"%@", loader.username]
//                                                           password:[NSString stringWithFormat:@"%@", loader.password]
//                                                        persistence:NSURLCredentialPersistenceNone];
//                [[challenge sender] useCredential:newCredential
//                       forAuthenticationChallenge:challenge];
//            } else {
//                RKLogWarning(@"Failed authentication challenge after %ld failures", (long)[challenge previousFailureCount]);
//                [[challenge sender] cancelAuthenticationChallenge:challenge];
//            }

            
        };
        
        loader.onDidLoadResponse = ^(RKResponse *response) {
            NSString *authToken = [response.allHeaderFields objectForKey:kAccessTokenHeader];
            XLog(@"getting accesstoken : %@", authToken);
            
            [[SettingsStoreUserDefaults sharedStore] setObject:authToken forKey:kAccessToken];
            [[SettingsStoreUserDefaults sharedStore] synchronize];

//            TODO: handle login dialog!
            // call selector on Main Thread (search for correct message)!
//            if (response.isUnauthorized) {
//                // we need to auth
//                needsAuthentication = YES;
//                [[NSNotificationCenter defaultCenter] postNotificationName:NOTIFICATION_AUTHENTICATION_NEEDED
//                                                                    object:nil
//                                                                  userInfo:
//                 [NSDictionary dictionaryWithObject:
//                  ^() {
//                      // retry block
//                      XLog(@"counter %d", _retryCounter);
//                      if (_retryCounter < 3) {
//                          _retryCounter++;
//                          [self loadObjectsAtResourcePath:ressourcePath usingBlock:block];
//                      }
//                  }
//                                             forKey:kAuthenticationBlock]];
//            } else {
//                _retryCounter = 0;
//            }
        };

        loader.onDidLoadObjects = ^(NSArray *objects) {
            if (!needsAuthentication) {
                block(objects, nil);
            }
            
        };
        
        loader.onDidFailWithError = ^(NSError *error) {
            if (!needsAuthentication) {
                block(nil, error);    
            }
        };

    }];
}


/**
 Asks if the app is handling the authentication challenge for the given NSURLProtectionSpace
 
 @param request The RKRequest object that was handling the loading.
 @param space The NSURLProtectionSpace for the authentication.
 */
- (BOOL)request:(RKRequest *)request canAuthenticateAgainstProtectionSpace:(NSURLProtectionSpace *)space {
    XLog();
    return NO;
}

/**
 Sent when an authentication challenge is send from the server
 
 @param request The RKRequest object that was handling the loading.
 @param space The NSURLAuthenticationChallenge for the authentication.
 */
- (void)request:(RKRequest *)request didReceiveAuthenticationChallenge:(NSURLAuthenticationChallenge *)challenge {
    XLog();
}

- (void)saveServerListAsUserDefault:(NSMutableArray *)serverList {
    // only save server names! We don't want to save status or anything else
    NSMutableArray *serverNames = [[NSMutableArray alloc] init];
    
    for (Server *server in serverList) {
        [serverNames addObject:server.serverName];
    }
    
    NSData *myEncodedObject = [NSKeyedArchiver archivedDataWithRootObject:serverNames];
    [[SettingsStoreUserDefaults sharedStore]
     setObject:myEncodedObject forKey:klocalServerList];
    [[SettingsStoreUserDefaults sharedStore] synchronize];
}

- (NSMutableArray *)fetchLocalServerList {
    NSMutableArray *result;
    NSData *myEncodedObject = [[SettingsStoreUserDefaults sharedStore]
                               objectForKey:klocalServerList];

    NSMutableArray *serverNames;
    if (myEncodedObject && [myEncodedObject isKindOfClass:[NSData class]]) {
        id unarchived = [NSKeyedUnarchiver unarchiveObjectWithData: myEncodedObject];
        if ([unarchived isKindOfClass:[NSMutableArray class]]) {
            serverNames = (NSMutableArray *) unarchived;
        }
    }
    
    if (serverNames) {
        // we have to get the real data from our server for these serverNames
        result = [self fetchServerListForServerNames:serverNames];
    }

    return result;
}

- (NSMutableArray *)fetchServerListForServerNames:(NSMutableArray *)serverNames {
    // DUMMY, at this point we must call our data server!
    NSMutableArray *serverList = [self fetchDummyServerData];
    NSMutableArray *result = [[NSMutableArray alloc] init];

    // we have to go with servernames here, because we need the same order as before
    for (NSString *serverName in serverNames) {
        for (Server *server in serverList) {
            if ([server.serverName isEqualToString:serverName]) {
                [result addObject:server];
            }
        }
    }
    
    return result;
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
            [libVol setOwner:[self stringWithString:@"Server" andCounter:0]];                
        } else {
            [libVol setOwner:[self stringWithString:@"Server" andCounter:10]];                
        }

        if (i % 2 == 0) {
            [libVol setStatus:@"private"];                
        } else {
            [libVol setStatus:@"scratch"];                
        }
        
        [libVol setVolumeName:[self stringWithString:@"VolumeName" andCounter:10 * i]];                
        
        libVol.library = library;
        [result addObject:libVol];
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
        if (i % 3 == 0) {
            [library setLibraryType:@"ACSLS"];
        } else if (i % 4 == 0){
            [library setLibraryType:@"MANUAL"];
        } else if (i % 5 == 0){
            [library setLibraryType:@"349X"];
        } else {
           [library setLibraryType:@"SCSI"];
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

// TODO: this must be done on server side!
- (NSMutableArray *)filterLibraryVolumes:(NSArray *)libraryVolumes withDictionary:(NSDictionary *)filters {
    return [[Common filterArray:libraryVolumes withDictionary:filters withOR:NO andExactMatch:YES] mutableCopy];
}

- (NSString *)stringWithString:(NSString *)string andCounter:(int)counter {
   return [NSString stringWithFormat:[string stringByAppendingString:@"_%d"], counter];
}

- (NSMutableArray *)searchForServerWithServerName:(NSString *)serverName {
    // decide, where to filter / search: server or client?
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
        [newServer setServerName:[NSString stringWithFormat:@"Server_%d", i]];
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