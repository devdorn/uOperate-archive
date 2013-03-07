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
#import "TsmServer.h"
#import "TsmServers.h"
#import "ActionCommand.h"
#import "ServerActivity.h"
#import "StoragePool.h"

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

// serverActivity
- (void)loadServerActivitiesForServer:(TsmServer *)server
                withRequestIdentifier:(id)requestIdentifier
                             andBlock:(void (^)(id data, NSError *error))block;

- (void)loadServerActivitiyLogMessagesForServer:(TsmServer *)server
                              withRequestFilter:(RequestFilter *)requestFilter
                          withRequestIdentifier:(id)requestIdentifier
                                       andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block;

// global OperationItems loading
- (void)loadOperationItemsForServer:(TsmServer *)server
               withOperationItemTyp:(OperationItemType)operationItemType
                  withRequestFilter:(RequestFilter *)requestFilter
              withRequestIdentifier:(id)requestIdentifier
                           andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block;

- (void)loadOperationItemsForServer:(TsmServer *)server
               withOperationItemTyp:(OperationItemType)operationItemType
          andOperationItemsToUpdate:(NSArray *)operationItems
              withRequestIdentifier:(id)requestIdentifier
                           andBlock:(void (^)(id data, NSError * error))block;

// special operationItem handling

- (void)loadStoragePoolVolumesForServer:(TsmServer *)server
                        withStoragePool:(StoragePool *)storagePool
                      withRequestFilter:(RequestFilter *)requestFilter
                  withRequestIdentifier:(id)requestIdentifier
                               andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block;

- (void)loadStoragePoolSpaceTriggersForServer:(TsmServer *)server
                              withStoragePool:(StoragePool *)storagePool
                            withRequestFilter:(RequestFilter *)requestFilter
                        withRequestIdentifier:(id)requestIdentifier
                                     andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block;

@end