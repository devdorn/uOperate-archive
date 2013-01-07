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

@class TsmServer;
@class TsmServers;
@class Library;
@class ActionCommand;

@interface OperationsStore : NSObject <ChallengeHandlerDelegate>

@property (nonatomic, strong) ChallengeHandler *currentChallenge;
@property (nonatomic, strong) NSMutableDictionary *currentRequests;

+ (OperationsStore *)sharedStore;
- (void)cancelRequestWithRequestIdentifier:(id)requestIdentifier;

// Servers
+ (TsmServer *)serverWithId:(NSString *)itemId fromDataSource:(NSArray *)dataSource;
- (TsmServers *)loadLocalServers;
- (NSMutableArray *)searchForServerWithServerName:(NSString *)serverName inList:(NSArray *)serverList;
- (void)saveServerListAsUserDefault:(NSMutableArray *)serverList;
- (void)loadServersWithRequestIdentifier:(id)requestIdentifier andBlock:(void (^)(id data, NSError * error))block;
- (void)loadLocalServerListWithRequestIdentifier:(id)requestIdentifier
                                        andBlock:(void (^)(id data, NSError * error))block;

// Capabilities
- (void)loadCapabilityIdentifiersForServer:(TsmServer *)server
                     withRequestIdentifier:(id)requestIdentifier
                                  andBlock:(void (^)(id data, NSError * error))block;
- (void)loadCapabilityIdentifiersForServer:(TsmServer *)server
                         andOperationItems:(NSArray *)operationItems
                     withRequestIdentifier:(id)requestIdentifier
                                  andBlock:(void (^)(id data, NSError * error))block;

// Command
- (void)executeCommand:(ActionCommand *)actionCommand
          forServer:(TsmServer*)server
withRequestIdentifier:(id)requestIdentifier andBlock:(void (^)(NSError * error))block;

// Processes
- (void)loadCurrentProcessesForServer:(TsmServer *)server
                     andOperationItem:(OperationItem *)operationItem
                withRequestIdentifier:(id)requestIdentifier
                             andBlock:(void (^)(id data, NSError * error))block;
- (void)loadCurrentProcessesForServer:(TsmServer *)server
                 andOperationItemType:(OperationItemType)operationItemType
                withRequestIdentifier:(id)requestIdentifier
                             andBlock:(void (^)(id data, NSError * error))block;

- (void)cancelProcessForServer:(TsmServer *)server andProcessId:(NSString *)processId
         withRequestIdentifier:(id)requestIdentifier
                      andBlock:(void (^)(id data, NSError * error))block;

- (void)replyProcessForServer:(TsmServer *)server andProcessId:(NSString *)processId
        withRequestIdentifier:(id)requestIdentifier
                     andBlock:(void (^)(id data, NSError * error))block;

// global OperationItems loading
- (void)loadOperationItemsForServer:(TsmServer *)server
               withOperationItemTyp:(OperationItemType)operationItemType
              withRequestIdentifier:(id)requestIdentifier
                           andBlock:(void (^)(id data, NSError * error))block;

// Libraries
- (void)loadLibrariesForServer:(TsmServer *)server
         withRequestIdentifier:(id)requestIdentifier
                      andBlock:(void (^)(id data, NSError * error))block;

- (void)loadLibraryVolumesForLibrary:(Library *)library
                          withFilter:(NSDictionary *)filter
                   requestIdentifier:(id)requestIdentifier
                            andBlock:(void (^)(id data, NSError * error))block;

// Drives
- (void)loadDrivesForServer:(TsmServer *)server
      withRequestIdentifier:(id)requestIdentifier
                   andBlock:(void (^)(id data, NSError * error))block;

// Datamovers
- (void)loadDatamoversForServer:(TsmServer *)server
          withRequestIdentifier:(id)requestIdentifier
                       andBlock:(void (^)(id data, NSError *error))block;

// Paths
- (void)loadPathsForServer:(TsmServer *)server
     withRequestIdentifier:(id)requestIdentifier
                  andBlock:(void (^)(id data, NSError *error))block;

@end