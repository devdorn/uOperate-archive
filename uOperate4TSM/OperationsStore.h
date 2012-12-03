//
//  URWOperationalStore.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "ChallengeHandler.h"
#import "OperationItem.h"

@class Server;
@class Servers;
@class Library;
@class ActionCommand;

@interface OperationsStore : NSObject <ChallengeHandlerDelegate>

@property (nonatomic, strong) ChallengeHandler *currentChallenge;
@property (nonatomic, strong) NSMutableDictionary *currentRequests;

+ (OperationsStore *)sharedStore;
- (void)cancelRequestWithRequestIdentifier:(id)requestIdentifier;

// Servers
+ (Server *)serverWithId:(NSString *)itemId fromDataSource:(NSArray *)dataSource;
- (Servers *)loadLocalServers;
- (NSMutableArray *)searchForServerWithServerName:(NSString *)serverName inList:(NSArray *)serverList;
- (void)saveServerListAsUserDefault:(NSMutableArray *)serverList;
- (void)loadServersWithRequestIdentifier:(id)requestIdentifier andBlock:(void (^)(id data, NSError * error))block;
- (void)loadLocalServerListWithRequestIdentifier:(id)requestIdentifier
                                        andBlock:(void (^)(id data, NSError * error))block;

// Capabilities
- (void)loadCapabilityIdentifiersForServer:(Server *)server
                     withRequestIdentifier:(id)requestIdentifier
                                  andBlock:(void (^)(id data, NSError * error))block;
- (void)loadCapabilityIdentifiersForServer:(Server *)server
                         andOperationItems:(NSArray *)operationItems
                     withRequestIdentifier:(id)requestIdentifier
                                  andBlock:(void (^)(id data, NSError * error))block;

// Command
- (void)executeCommand:(ActionCommand *)actionCommand
          forServer:(Server*)server
withRequestIdentifier:(id)requestIdentifier andBlock:(void (^)(NSError * error))block;

// Processes
- (void)loadCurrentProcessesForServer:(Server *)server
                     andOperationItem:(OperationItem *)operationItem
                withRequestIdentifier:(id)requestIdentifier
                             andBlock:(void (^)(id data, NSError * error))block;
- (void)loadCurrentProcessesForServer:(Server *)server
                 andOperationItemType:(OperationItemType)operationItemType
                withRequestIdentifier:(id)requestIdentifier
                             andBlock:(void (^)(id data, NSError * error))block;

- (void)cancelProcessForServer:(Server *)server andProcessId:(NSString *)processId
         withRequestIdentifier:(id)requestIdentifier
                      andBlock:(void (^)(id data, NSError * error))block;

- (void)replyProcessForServer:(Server *)server andProcessId:(NSString *)processId
        withRequestIdentifier:(id)requestIdentifier
                     andBlock:(void (^)(id data, NSError * error))block;

// global OperationItems loading
- (void)loadOperationItemsForServer:(Server *)server
               withOperationItemTyp:(OperationItemType)operationItemType
              withRequestIdentifier:(id)requestIdentifier
                           andBlock:(void (^)(id data, NSError * error))block;

// Libraries
- (void)loadLibrariesForServer:(Server *)server withRequestIdentifier:(id)requestIdentifier andBlock:(void (^)(id data, NSError * error))block;
- (void)loadLibraryVolumesForLibrary:(Library *)library
                          withFilter:(NSDictionary *)filter
                   requestIdentifier:(id)requestIdentifier
                            andBlock:(void (^)(id data, NSError * error))block;

// Drives
- (void)loadDrivesForServer:(Server *)server withRequestIdentifier:(id)requestIdentifier andBlock:(void (^)(id data, NSError * error))block;

@end