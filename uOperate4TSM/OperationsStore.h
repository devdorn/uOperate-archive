//
//  URWOperationalStore.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "ChallengeHandler.h"

@class Server;
@class Servers;
@class Library;

@interface OperationsStore : NSObject <ChallengeHandlerDelegate>

@property (nonatomic, strong) ChallengeHandler *currentChallenge;
@property (nonatomic, strong) NSMutableDictionary *currentRequests;

+ (OperationsStore *)sharedStore;
+ (Server *)serverWithName:(NSString *)serverName fromDataSource:(NSArray *)dataSource;

- (NSMutableArray *)fetchLocalServerList;
- (void)saveServerListAsUserDefault:(NSMutableArray *)serverList;
    
- (NSMutableArray *)fetchServerList;
- (NSMutableArray *)searchForServerWithServerName:(NSString *)serverName;

- (NSMutableArray *)fetchLibraryVolumesForLibrary:(Library *)library;
- (NSMutableArray *)filterLibraryVolumes:(NSArray *)libraryVolumes withDictionary:(NSDictionary *)filters;

- (NSMutableArray *)fetchDrivesForServer:(Server *)server;
- (NSMutableArray *)fetchLibrariesForServer:(Server *)server;

//- (void)loadObjectsAtResourcePath:(NSString *)ressourcePath withServer:(Server *)server requestIdentifier:(id)requestIdentifier usingBlock:(void (^)(id data, NSError * error))block;
//- (void)postObject:(NSObject *)object withServer:(Server *)server requestIdentifier:(id)requestIdentifier usingBlock:(void (^)(id data, NSError * error))block;

- (void)loadServersWithRequestIdentifier:(id)requestIdentifier andBlock:(void (^)(id data, NSError * error))block;
- (void)loadLocalServerListWithRequestIdentifier:(id)requestIdentifier
                                        andBlock:(void (^)(id data, NSError * error))block;
- (void)loadLibrariesForServer:(Server *)server withRequestIdentifier:(id)requestIdentifier andBlock:(void (^)(id data, NSError * error))block;
- (void)loadLibraryVolumesForLibrary:(Library *)library
                          withFilter:(NSDictionary *)filter
                   requestIdentifier:(id)requestIdentifier
                            andBlock:(void (^)(id data, NSError * error))block;

- (Servers *)loadLocalServers;

- (void)loadDrivesForServer:(Server *)server withRequestIdentifier:(id)requestIdentifier andBlock:(void (^)(id data, NSError * error))block;
- (void)cancelRequestWithRequestIdentifier:(id)requestIdentifier;

@end