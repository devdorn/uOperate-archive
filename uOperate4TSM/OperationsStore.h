//
//  URWOperationalStore.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "ChallengeHandler.h"
#import "BaseOperationItem.h"
#import "RequestFilter.h"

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
- (void)saveServerListAsUserDefault:(NSMutableArray *)serverList;
- (void)loadServersWithRequestIdentifier:(id)requestIdentifier andBlock:(void (^)(id data, NSError * error))block;
- (void)loadLocalServerListWithRequestIdentifier:(id)requestIdentifier
                                        andBlock:(void (^)(id data, NSError * error))block;

- (NSMutableArray *)searchForTitel:(NSString *)title inList:(NSArray *)operationItemsList;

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
 withRequestIdentifier:(id)requestIdentifier andBlock:(void (^)(id data, NSError *error))block;

// Processes
- (void)loadCurrentProcessesForServer:(TsmServer *)server
                     andOperationItem:(BaseOperationItem *)operationItem
                withRequestIdentifier:(id)requestIdentifier
                             andBlock:(void (^)(id data, NSError *error))block;
- (void)loadCurrentProcessesForServer:(TsmServer *)server
                 andOperationItemType:(OperationItemType)operationItemType
                withRequestIdentifier:(id)requestIdentifier
                             andBlock:(void (^)(id data, NSError *error))block;

- (void)cancelProcessForServer:(TsmServer *)server andProcessId:(NSString *)processId
         withRequestIdentifier:(id)requestIdentifier
                      andBlock:(void (^)(id data, NSError * error))block;

- (void)replyProcessForServer:(TsmServer *)server andProcessId:(NSString *)processId
        withRequestIdentifier:(id)requestIdentifier
                     andBlock:(void (^)(id data, NSError * error))block;

// global OperationItems loading
- (void)loadOperationItemsForServer:(TsmServer *)server
               withOperationItemTyp:(OperationItemType)operationItemType
                  withRequestFilter:(RequestFilter *)requestFilter
              withRequestIdentifier:(id)requestIdentifier
                           andBlock:(void (^)(id data, NSUInteger maxRecordCount,  NSError *error))block;

- (void)loadOperationItemsForServer:(TsmServer *)server
               withOperationItemTyp:(OperationItemType)operationItemType
          andOperationItemsToUpdate:(NSArray *)operationItems
              withRequestIdentifier:(id)requestIdentifier
                           andBlock:(void (^)(id data, NSError * error))block;

// special handling for LibraryVolumes
- (void)loadLibraryVolumesForLibrary:(Library *)library
                   withRequestFilter:(RequestFilter *)requestFilter
                   requestIdentifier:(id)requestIdentifier
                            andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSError * error))block;

@end