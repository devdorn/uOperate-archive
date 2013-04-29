//
//  URWOperationalStore.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationsStore.h"
#import <RestKit/RestKit.h>

#import "ObjectMappings.h"
#import "SettingsManager.h"
#import "ListFilterProperty.h"
#import "SettingsStoreUserDefaults.h"
#import "Session.h"

#define klocalServerList @"LocalServerList"

#define kAccessToken @"AccessToken"
#define serversRessourcePath @"/tsmservers"

@interface OperationsStore ()
@property (nonatomic, strong) RKObjectManager *objectManager;
@end

@implementation OperationsStore

#pragma mark - Init

+ (OperationsStore *)sharedStore {
    static OperationsStore *operationalStore = nil;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        operationalStore = [[super allocWithZone:NULL] init];
        operationalStore.currentRequests = [[NSMutableDictionary alloc] init];
    });
    return operationalStore;
}

- (RKObjectManager *)objectManager {
    RKURL *baseUrl = [RKURL URLWithBaseURL:
                      [NSURL URLWithString:[[SettingsManager sharedManager] baseServerUrl]]];
    if (!baseUrl) {
        return nil;
    }
    
    BOOL initMappings = YES;
    
//    RKLogSetAppLoggingLevel(RKLogLevelDebug);
//    RKLogConfigureByName("RestKit/Network", RKLogLevelDebug);
//    RKLogConfigureByName("RestKit/ObjectMapping", RKLogLevelDebug);

    if (![RKObjectManager sharedManager]) {
        _objectManager = [[RKObjectManager alloc] initWithBaseURL:baseUrl];
    } else {
        _objectManager = [RKObjectManager sharedManager];
        initMappings = NO;
    }
    
    // base url changed (should only be the case in development)
    if (![Common string:baseUrl.absoluteString isEqualToString:_objectManager.baseURL.absoluteString]) {
        _objectManager = nil;
        _objectManager = [[RKObjectManager alloc] initWithBaseURL:baseUrl];
        initMappings = YES;
    }

    _objectManager.requestQueue.showsNetworkActivityIndicatorWhenBusy = YES;
    _objectManager.serializationMIMEType = RKMIMETypeJSON;

    // we ned this, because we have posts where the order ist important (eg: ServerScript)
    // sorry...
    _objectManager.requestQueue.concurrentRequestsLimit = 1;
    
    
    if (initMappings) {
        [[OperationsStore sharedStore] initObjectMappingsForObjectManager:_objectManager];
    }
    
    return _objectManager;
}

// Apple suggestion for singleton
+ (id)allocWithZone:(NSZone *)zone {
    return [self sharedStore];
}

// we don't want to generate multiple copies of the singleton.
- (id)copyWithZone:(NSZone *)zone {
    return self;
}

- (void)initObjectMappingsForObjectManager:(RKObjectManager *)objectManager {
    // Date/Time mapping > Restkit mapps with UTC (00:00)
    // be careful: addDefaultDateFormatterForString doesn't work for iOS 5.* (don't ask!) maybe "en_US_POSIX" is the issue....
    // so we use the un-convenience Methods
    static NSDateFormatter *preferredDateFormatter = nil;
    if (preferredDateFormatter == nil) {
        preferredDateFormatter = [[NSDateFormatter alloc] init];
        preferredDateFormatter.dateFormat = @"yyyy-MM-dd'T'HH:mm:ss'Z'";
        preferredDateFormatter.timeZone = [NSTimeZone timeZoneWithAbbreviation:[[SettingsManager sharedManager]timeZoneForRestkitMapping]];
    }
    [RKObjectMapping addDefaultDateFormatter:preferredDateFormatter];
    
    // mapping
    [objectManager.mappingProvider setMapping:ResultStatusMappings.RKObjectMapping forKeyPath:@"status"];

    [objectManager.mappingProvider setMapping:TsmServerMappings.RKObjectMapping forKeyPath:@"data.tsmServers"];
    [objectManager.mappingProvider setSerializationMapping:[TsmServersMappings.RKObjectMapping inverseMapping]
                                                  forClass:[TsmServers class]];
    [objectManager.mappingProvider setSerializationMapping:[ActionCommandMappings.RKObjectMapping inverseMapping]
                                                  forClass:[ActionCommand class]];
    [objectManager.mappingProvider setSerializationMapping:[CapabilityPostRequestWrapperMappings.RKObjectMapping inverseMapping]
                                                  forClass:[CapabilityPostRequestWrapper class]];
    [objectManager.mappingProvider setSerializationMapping:[OperationItemRefreshPostRequestWrapperMappings.RKObjectMapping inverseMapping]
                                                  forClass:[OperationItemRefreshPostRequestWrapper class]];

    [objectManager.mappingProvider setMapping:CapabilityMappings.RKObjectMapping forKeyPath:@"data.capabilities"];
    [objectManager.mappingProvider setMapping:ServerActivityMappings.RKObjectMapping forKeyPath:@"data.serverActivities"];
    [objectManager.mappingProvider setMapping:ServerActivityLogMessageMappings.RKObjectMapping forKeyPath:@"data.serverActivityLogMessages"];

    [objectManager.mappingProvider setMapping:ActionCommandMappings.RKObjectMapping forKeyPath:@"data.executionCommand"];
    
    /* OperationItems */
    [objectManager.mappingProvider setMapping:AdminScheduleMappings.RKObjectMapping forKeyPath:@"data.adminSchedules"];
    [objectManager.mappingProvider setMapping:AssociationMappings.RKObjectMapping forKeyPath:@"data.associations"];
    [objectManager.mappingProvider setMapping:BackupRestoreNodeMappings.RKObjectMapping forKeyPath:@"data.backupRestoreNodes"];
    [objectManager.mappingProvider setMapping:ConnectedComputerMappings.RKObjectMapping forKeyPath:@"data.connectedComputers"];
    [objectManager.mappingProvider setMapping:ClientNodeMappings.RKObjectMapping forKeyPath:@"data.clientNodes"];
    [objectManager.mappingProvider setMapping:ClientOptionSetMappings.RKObjectMapping forKeyPath:@"data.clientOptionSets"];
    [objectManager.mappingProvider setMapping:ClientScheduleMappings.RKObjectMapping forKeyPath:@"data.clientSchedules"];
    [objectManager.mappingProvider setMapping:CollocationGroupMappings.RKObjectMapping forKeyPath:@"data.collocationGroups"];
    [objectManager.mappingProvider setMapping:ConnectedServerMappings.RKObjectMapping forKeyPath:@"data.connectedServers"];
    [objectManager.mappingProvider setMapping:TsmDatabaseLogMappings.RKObjectMapping forKeyPath:@"data.tsmDatabaseLogs"];
    [objectManager.mappingProvider setMapping:DatamoverMappings.RKObjectMapping forKeyPath:@"data.datamovers"];
    [objectManager.mappingProvider setMapping:DriveMappings.RKObjectMapping forKeyPath:@"data.drives"];
    [objectManager.mappingProvider setMapping:DomainMappings.RKObjectMapping forKeyPath:@"data.domains"];
    [objectManager.mappingProvider setMapping:LibraryMappings.RKObjectMapping forKeyPath:@"data.libraries"];
    [objectManager.mappingProvider setMapping:LibraryVolumeMappings.RKObjectMapping forKeyPath:@"data.libraryVolumes"];
    [objectManager.mappingProvider setMapping:ManagementClassMappings.RKObjectMapping forKeyPath:@"data.managementClasses"];
    [objectManager.mappingProvider setMapping:PathMappings.RKObjectMapping forKeyPath:@"data.paths"];
    [objectManager.mappingProvider setMapping:PolicySetMappings.RKObjectMapping forKeyPath:@"data.policySets"];
    [objectManager.mappingProvider setMapping:TsmProcessMappings.RKObjectMapping forKeyPath:@"data.tsmProcesss"];
    [objectManager.mappingProvider setMapping:ServerScriptMappings.RKObjectMapping forKeyPath:@"data.serverScripts"];
    [objectManager.mappingProvider setMapping:ServerOptionMappings.RKObjectMapping forKeyPath:@"data.serverOptions"];
    [objectManager.mappingProvider setMapping:StoragePoolMappings.RKObjectMapping forKeyPath:@"data.storagePools"];
    [objectManager.mappingProvider setMapping:StoragePoolVolumeMappings.RKObjectMapping forKeyPath:@"data.storagePoolVolumes"];
    [objectManager.mappingProvider setMapping:StoragePoolSpaceTriggerMappings.RKObjectMapping forKeyPath:@"data.storagePoolSpaceTrigges"];
    [objectManager.mappingProvider setMapping:TsmAdministratorMappings.RKObjectMapping forKeyPath:@"data.tsmAdministrators"];
    [objectManager.mappingProvider setMapping:TsmSessionMappings.RKObjectMapping forKeyPath:@"data.tsmSessions"];
    [objectManager.mappingProvider setMapping:DeviceclassMappings.RKObjectMapping forKeyPath:@"data.deviceclasses"];
    [objectManager.mappingProvider setMapping:TsmDatabaseMappings.RKObjectMapping forKeyPath:@"data.tsmDatabases"];
    [objectManager.mappingProvider setMapping:TsmDatabaseLogVolumeMappings.RKObjectMapping forKeyPath:@"data.tsmDatabaseLogVolumes"];
    [objectManager.mappingProvider setMapping:TsmDatabaseLogMappings.RKObjectMapping forKeyPath:@"data.tsmDatabaseLogs"];
    [objectManager.mappingProvider setMapping:TsmDatabaseVolumeMappings.RKObjectMapping forKeyPath:@"data.tsmDatabaseVolumes"];
    [objectManager.mappingProvider setMapping:ServerGroupMappings.RKObjectMapping forKeyPath:@"data.serverGroups"];
    [objectManager.mappingProvider setMapping:GroupMemberMappings.RKObjectMapping forKeyPath:@"data.groupMembers"];
    [objectManager.mappingProvider setMapping:GroupMemberNameMappings.RKObjectMapping forKeyPath:@"data.groupMemberNames"];
    
    // routing
    RKObjectRouter *router = objectManager.router;
    
    // Define a default resource path for HTTPPost to service
    [router routeClass:[TsmServers class] toResourcePath:serversRessourcePath forMethod:RKRequestMethodPOST];

}

#pragma mark - Servers

- (void)loadServersWithRequestIdentifier:(id)requestIdentifier
                                andBlock:(void (^)(id data, NSError * error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]) {
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyServerData];
            block(data, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:serversRessourcePath
                         withServer:nil
                  withRequestFilter:nil
                  withRequestIdentifier:requestIdentifier
                          usingBlock:^(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error) {
                              block(data, error);
                          }];
}


- (void)loadLocalServerListWithRequestIdentifier:(id)requestIdentifier
                                        andBlock:(void (^)(id data, NSError * error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyLocalServerList];
            block(data, nil);
        }];
        return;
    }

    TsmServers *servers = [self loadLocalServers];
    
    [self postObject:servers withServer:nil
   requestIdentifier:requestIdentifier
          usingBlock:^(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error) {
        block(data, error);
    }];
}


- (TsmServers *)loadLocalServers {
    // get frozen servernames
    NSData *myEncodedObject = [[SettingsStoreUserDefaults sharedStore]
                               objectForKey:klocalServerList];
    
    NSMutableArray *serverIds;
    if (myEncodedObject && [myEncodedObject isKindOfClass:[NSData class]]) {
        id unarchived = [NSKeyedUnarchiver unarchiveObjectWithData: myEncodedObject];
        if ([unarchived isKindOfClass:[NSMutableArray class]]) {
            serverIds = (NSMutableArray *) unarchived;
        }
    }
    
    TsmServers *servers = [[TsmServers alloc] init];
    
    // construct "empty" servers to get the latest Data from the service
    if (serverIds) {
        for (NSString *serverId in serverIds) {
            TsmServer *server = [[TsmServer alloc] initWithServerId:serverId];
            server.serverName = serverId;
            [servers.list addObject:server];
        }
    }
    
    return servers;
}

+ (TsmServer *)serverWithId:(NSString *)serverId fromDataSource:(NSArray *)dataSource{
    for (TsmServer *server in dataSource) {
        if ([Common string:server.serverId isEqualToString:serverId]) {
            return server;
        }
    }
    return nil;
}

- (void)saveServerListAsUserDefault:(NSMutableArray *)serverList {
    // only save server names! We don't want to save status or anything else
    NSMutableArray *serverIds = [[NSMutableArray alloc] init];
    
    for (TsmServer *server in serverList) {
        [serverIds addObject:server.serverId];
    }
    
    NSData *myEncodedObject = [NSKeyedArchiver archivedDataWithRootObject:serverIds];
    [[SettingsStoreUserDefaults sharedStore]
     setObject:myEncodedObject forKey:klocalServerList];
    [[SettingsStoreUserDefaults sharedStore] synchronize];
}

- (NSMutableArray *)searchForTitel:(NSString *)title inList:(NSArray *)operationItemsList{
    return [[Common filterArray:operationItemsList withKey:@"title" containsValue:title] mutableCopy];
}

- (void)executeCommand:(ActionCommand *)actionCommand
          forServer:(TsmServer*)server
withRequestIdentifier:(id)requestIdentifier andBlock:(void (^)(id data, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            actionCommand.resultString = [NSString stringWithFormat:@"Nice!\n%@", actionCommand.commandString];
            block(actionCommand, nil);
        }];
        return;
    }
    
    RKObjectRouter *router = self.objectManager.router;
    
    // Define a default resource path for HTTPPost to service
    [router routeClass:[ActionCommand class]
        toResourcePath:[self ressourcePathForServer:server withPath:@"execute"] forMethod:RKRequestMethodPOST];
    
    [self postObject:actionCommand
          withServer:nil
   requestIdentifier:requestIdentifier
          usingBlock:^(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount,  NSError *error) {
              if (![data isKindOfClass:[NSArray class]]
                  || [data count] != 1) {
                  block(nil, error);
              } else {
                  NSArray *newData = ((NSArray *)data);
                  block(newData.lastObject, error);
              }
    }];
}


#pragma mark - Capabilities
- (void)loadCapabilityIdentifiersForServer:(TsmServer *)server
                withRequestIdentifier:(id)requestIdentifier
                             andBlock:(void (^)(id data, NSError * error))block {

    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyIdentifiersForServer:server];
            block(data, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:@"capabilities"]
                         withServer:server
                  withRequestFilter:nil
                  withRequestIdentifier:requestIdentifier
                         usingBlock:^(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error) {
                             block(data, error);
                         }];
}


- (void)loadCapabilityIdentifiersForServer:(TsmServer *)server
                     andOperationItems:(NSArray *)operationItems
                     withRequestIdentifier:(id)requestIdentifier
                                  andBlock:(void (^)(id data, NSError * error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyIdentifiersForServer:server
                                                                          andOperationItems:operationItems];
            block(data, nil);
        }];
        return;
    }
    
    CapabilityPostRequestWrapper *wrapper = [[CapabilityPostRequestWrapper alloc] init];
    for (BaseOperationItem *item in operationItems) {
        CapabilityPostRequest *req = [[CapabilityPostRequest alloc] initWithItemIdentifier:item.itemKeys andType:item.operationItemType];
        [wrapper.list addObject:req];
    }
    
    RKObjectRouter *router = self.objectManager.router;
    
    // Define a default resource path for HTTPPost to service
    [router routeClass:[CapabilityPostRequestWrapper class]
        toResourcePath:[self ressourcePathForServer:server withPath:@"capabilities"] forMethod:RKRequestMethodPOST];
    
    [self postObject:wrapper withServer:nil requestIdentifier:requestIdentifier
          usingBlock:^(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error) {
        block(data, error);
    }];
}

#pragma mark - Server Activities

- (void)loadServerActivitiesForServer:(TsmServer *)server
         withRequestIdentifier:(id)requestIdentifier
                      andBlock:(void (^)(id data, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyServerActivity];
            block(data, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:@"serverActivities"]
                         withServer:server
                  withRequestFilter:nil
                  withRequestIdentifier:requestIdentifier
                         usingBlock:^(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error) {
                             block(data, error);
                         }];
}


- (void)loadServerActivitiyLogMessagesForServer:(TsmServer *)server
                              withRequestFilter:(RequestFilter *)requestFilter
                          withRequestIdentifier:(id)requestIdentifier
                                       andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyServerActivityMessages];
            NSArray *filteredData = [Common pageArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:@"serverActivityLogMessages"]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}


#pragma mark - Global OperationItem loading

- (void)loadOperationItemsForServer:(TsmServer *)server
               withOperationItemTyp:(OperationItemType)operationItemType
                         andOperationItemsToUpdate:(NSArray *)operationItems
                     withRequestIdentifier:(id)requestIdentifier
                                  andBlock:(void (^)(id data, NSError * error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            block(operationItems, nil);
        }];
        return;
    }
    
    OperationItemRefreshPostRequestWrapper *wrapper = [[OperationItemRefreshPostRequestWrapper alloc] init];
    for (BaseOperationItem *item in operationItems) {
        OperationItemRefreshPostRequest *req = [[OperationItemRefreshPostRequest alloc]
                                                initWithName:item.name itemIdentifierKeys:item.itemKeys andType:item.operationItemType];;
        [wrapper.operationItems addObject:req];
    }
    
    RKObjectRouter *router = self.objectManager.router;
    
    // Define a default resource path for HTTPPost to service
    [router routeClass:[OperationItemRefreshPostRequestWrapper class]
        toResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:operationItemType]] forMethod:RKRequestMethodPOST];
    
    [self postObject:wrapper withServer:nil
   requestIdentifier:requestIdentifier
          usingBlock:^(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error) {
        block(data, error);
    }];
}

- (void)loadOperationItemsForServer:(TsmServer *)server
               withOperationItemTyp:(OperationItemType)operationItemType
                  withRequestFilter:(RequestFilter *)requestFilter
         withRequestIdentifier:(id)requestIdentifier
                      andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {

    switch (operationItemType) {
        case OperationItemTypeDrive: {
            [self loadDrivesForServer:server
             withRequestFilter:requestFilter
                withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
        case OperationItemTypeLibrary: {
            [self loadLibrariesForServer:server
                       withRequestFilter:requestFilter
                   withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
        case OperationItemTypeLibraryVolume: {
            [self loadLibraryVolumesForServer:server
                        withRequestFilter:requestFilter
                    withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
        case OperationItemTypeDatamover: {
            [self loadDatamoversForServer:server
                        withRequestFilter:requestFilter
                    withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
        case OperationItemTypeDeviceclass: {
            [self loadDeviceclassesForServer:server
                          withRequestFilter:requestFilter
                      withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
        case OperationItemTypePath: {
            [self loadPathsForServer:server
                   withRequestFilter:requestFilter
               withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
        case OperationItemTypeStoragePool: {
            [self loadStoragePoolsForServer:server
                          withRequestFilter:requestFilter
                      withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
        case OperationItemTypeStoragePoolVolume: {
            [NSException raise:@"Invalid generic function call."
                        format:@"StoragePoolVolume(%d) uses special function for data.", operationItemType];
            break;
        }
        case OperationItemTypeStoragePoolSpaceTrigger: {
            [self loadStoragePoolSpaceTriggersForServer:server
                          withRequestFilter:requestFilter
                      withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
        case OperationItemTypeTsmDatabase: {
            [self loadTsmDatabasesForServer:server
                          withRequestFilter:requestFilter
                    withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
        case OperationItemTypeTsmDatabaseLog: {
            [self loadTsmDatabaseLogsForServer:server
                          withRequestFilter:requestFilter
                      withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
        case OperationItemTypeTsmDatabaseVolume: {
            [self loadTsmDatabaseVolumesForServer:server
                          withRequestFilter:requestFilter
                      withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
        case OperationItemTypeTsmDatabaseLogVolume: {
            [self loadTsmDatabaseLogVolumesForServer:server
                          withRequestFilter:requestFilter
                      withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }

        case OperationItemTypeAdminSchedule: {
            [self loadAdminSchedulesForServer:server
                                   withRequestFilter:requestFilter
                               withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
        
        case OperationItemTypeServerScript: {
            [self loadServerScriptsForServer:server
                            withRequestFilter:requestFilter
                        withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
        
        case OperationItemTypeServerOption: {
            [self loadServerOptionsForServer:server
                           withRequestFilter:requestFilter
                       withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
            
        case OperationItemTypeServerGroup: {
            [self loadServerGroupsForServer:server
                           withRequestFilter:requestFilter
                       withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
            
        case OperationItemTypeGroupMemberName: {
            [self loadGroupMemberNamesForServer:server
                          withRequestFilter:requestFilter
                      withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
            
        case OperationItemTypeDomain: {
            [self loadDomainsForServer:server
                              withRequestFilter:requestFilter
                          withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
            
        case OperationItemTypePolicySet: {
            [self loadPolicySetsForServer:server
                              withRequestFilter:requestFilter
                          withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
            
        case OperationItemTypeManagementClass: {
            [self loadManagementClassesForServer:server
                              withRequestFilter:requestFilter
                          withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
           
        case OperationItemTypeClientSchedule: {
            [self loadClientSchedulesForServer:server
                               withRequestFilter:requestFilter
                           withRequestIdentifier:requestIdentifier andBlock:block];
            break;
        }
            
        default:{
            NSError *error = [NSError
                              errorWithDomain:ERROR_DOMAIN
                              code:-1
                              userInfo:[NSDictionary
                                        dictionaryWithObject:[NSString stringWithFormat:@"Operationtype: %d not supported.", operationItemType]
                                        forKey:NSLocalizedDescriptionKey]];
            block(nil, 0, 0, error);
            break;
        }
    }
}

#pragma mark - Libraries
- (void)loadLibrariesForServer:(TsmServer *)server
             withRequestFilter:(RequestFilter *)requestFilter
         withRequestIdentifier:(id)requestIdentifier
                      andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {

    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyLibrariesForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeLibrary]]
                         withServer:server
                  withRequestFilter:requestFilter
                  withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}

- (void)loadLibraryVolumesForServer:(TsmServer *)server
                  withRequestFilter:(RequestFilter *)requestFilter
              withRequestIdentifier:(id)requestIdentifier
                           andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError * error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyLibraryVolumesForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }

    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeLibraryVolume]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}

#pragma mark - Drives

- (void)loadDrivesForServer:(TsmServer *)server
          withRequestFilter:(RequestFilter *)requestFilter
      withRequestIdentifier:(id)requestIdentifier
                   andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyDrivesForServer:server];

            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeDrive]]
                         withServer:server
                  withRequestFilter:requestFilter
                  withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}


#pragma mark - Datamovers

- (void)loadDatamoversForServer:(TsmServer *)server
              withRequestFilter:(RequestFilter *)requestFilter
      withRequestIdentifier:(id)requestIdentifier
                   andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyDatamoversForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server
                                                        withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeDatamover]]
                         withServer:server
                  withRequestFilter:requestFilter
                  withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}

#pragma mark - Paths

- (void)loadPathsForServer:(TsmServer *)server
            withRequestFilter:(RequestFilter *)requestFilter
          withRequestIdentifier:(id)requestIdentifier
                       andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyPathsForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypePath]]
                         withServer:server
                  withRequestFilter:requestFilter 
                  withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}

#pragma mark - StoragePools

- (void)loadStoragePoolsForServer:(TsmServer *)server
                withRequestFilter:(RequestFilter *)requestFilter
     withRequestIdentifier:(id)requestIdentifier
                  andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyStoragePoolsForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeStoragePool]]
                         withServer:server
                  withRequestFilter:requestFilter
                  withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}


#pragma mark - StoragePoolVolumes

- (void)loadStoragePoolVolumesForServer:(TsmServer *)server
                        withStoragePool:(StoragePool *)storagePool
                withRequestFilter:(RequestFilter *)requestFilter
            withRequestIdentifier:(id)requestIdentifier
                         andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    NSString *storagePoolNameKey = @"storagePoolName";
    RequestFilter *newfilter = [requestFilter copy];
    if (![newfilter.filter objectForKey:storagePoolNameKey]) {
        // Attention, we are expecting array as value...
        [newfilter.filter setObject:@[storagePool.storagePoolName] forKey:storagePoolNameKey];
    }
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyStoragePoolVolumesForServer:server andStoragePool:storagePool];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:newfilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server
                                                        withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeStoragePoolVolume]]
                         withServer:server
                  withRequestFilter:newfilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:^(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error)
        {
         // to save database queries, we just fill the missing informations from current storagePool
         if (data) {
             for (StoragePoolVolume *volume in data) {
                 volume.storagePool = storagePool;
             }
         }
         block(data, maxRecordCount, maxFilteredRecordCount, error);
     }];
}

#pragma mark - StoragePoolSpaceTriggers

- (void)loadStoragePoolSpaceTriggersForServer:(TsmServer *)server
         withRequestFilter:(RequestFilter *)requestFilter
     withRequestIdentifier:(id)requestIdentifier
                  andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyStoragePoolSpaceTriggersForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeStoragePoolSpaceTrigger]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}


#pragma mark - Database

- (void)loadTsmDatabasesForServer:(TsmServer *)server
                            withRequestFilter:(RequestFilter *)requestFilter
                        withRequestIdentifier:(id)requestIdentifier
                                     andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyTsmDatabasesForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeTsmDatabase]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}


- (void)loadTsmDatabaseVolumesForServer:(TsmServer *)server
                withRequestFilter:(RequestFilter *)requestFilter
            withRequestIdentifier:(id)requestIdentifier
                         andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyTsmDatabaseVolumesForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeTsmDatabaseVolume]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}


- (void)loadTsmDatabaseLogsForServer:(TsmServer *)server
                   withRequestFilter:(RequestFilter *)requestFilter
               withRequestIdentifier:(id)requestIdentifier
                            andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyTsmDatabaseLogsForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeTsmDatabaseLog]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}

- (void)loadTsmDatabaseLogVolumesForServer:(TsmServer *)server
                         withRequestFilter:(RequestFilter *)requestFilter
                     withRequestIdentifier:(id)requestIdentifier
                                  andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyTsmDatabaseLogVolumesForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeTsmDatabaseLogVolume]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}

#pragma mark - Deviceclass
- (void)loadDeviceclassesForServer:(TsmServer *)server
                            withRequestFilter:(RequestFilter *)requestFilter
                        withRequestIdentifier:(id)requestIdentifier
                                     andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyDeviceclassesForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeDeviceclass]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}

#pragma mark - Adminschedule
- (void)loadAdminSchedulesForServer:(TsmServer *)server
                 withRequestFilter:(RequestFilter *)requestFilter
             withRequestIdentifier:(id)requestIdentifier
                          andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyAdminSchedulesForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeAdminSchedule]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}

#pragma mark - ServerScripts
- (void)loadServerScriptsForServer:(TsmServer *)server
                  withRequestFilter:(RequestFilter *)requestFilter
              withRequestIdentifier:(id)requestIdentifier
                           andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyServerScriptsForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeServerScript]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}

#pragma mark - ServerOptions
- (void)loadServerOptionsForServer:(TsmServer *)server
                 withRequestFilter:(RequestFilter *)requestFilter
             withRequestIdentifier:(id)requestIdentifier
                          andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyServerOptionsForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeServerOption]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}


#pragma mark - ServerGroups
- (void)loadServerGroupsForServer:(TsmServer *)server
                 withRequestFilter:(RequestFilter *)requestFilter
             withRequestIdentifier:(id)requestIdentifier
                          andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyServerGroupsForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeServerGroup]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}

- (void)loadGroupMemberNamesForServer:(TsmServer *)server
                withRequestFilter:(RequestFilter *)requestFilter
            withRequestIdentifier:(id)requestIdentifier
                         andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyGroupMemberNamesForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeGroupMemberName]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}

#pragma mark - Domains
- (void)loadDomainsForServer:(TsmServer *)server
                withRequestFilter:(RequestFilter *)requestFilter
            withRequestIdentifier:(id)requestIdentifier
                         andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyDomainsForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeDomain]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}

#pragma mark - PolicySets
- (void)loadPolicySetsForServer:(TsmServer *)server
           withRequestFilter:(RequestFilter *)requestFilter
       withRequestIdentifier:(id)requestIdentifier
                    andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyPolicySetsForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypePolicySet]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}

#pragma mark - ManagementClasses
- (void)loadManagementClassesForServer:(TsmServer *)server
              withRequestFilter:(RequestFilter *)requestFilter
          withRequestIdentifier:(id)requestIdentifier
                       andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyManagementClassesForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeManagementClass]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}


#pragma mark - Clientschedule
- (void)loadClientSchedulesForServer:(TsmServer *)server
                  withRequestFilter:(RequestFilter *)requestFilter
              withRequestIdentifier:(id)requestIdentifier
                           andBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error))block {
    
    if ([[SettingsManager sharedManager] useDemoData]){
        // just want the block to run during the next iteration of the main loop
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            NSMutableArray *data = [[OperationsStore sharedStore] dummyClientSchedulesForServer:server];
            NSArray *filteredData = [Common filterArray:data usingRequestFilter:requestFilter];
            block(filteredData, data.count, filteredData.count, nil);
        }];
        return;
    }
    
    [self loadObjectsAtResourcePath:[self ressourcePathForServer:server withPath:[self ressourcePathForOperationItemTyp:OperationItemTypeClientSchedule]]
                         withServer:server
                  withRequestFilter:requestFilter
              withRequestIdentifier:requestIdentifier
                         usingBlock:block];
}

#pragma mark - Helper

- (NSString *)ressourcePathForOperationItemTyp:(OperationItemType )operationItemType {
    NSString *result;
    
    switch (operationItemType) {
        case OperationItemTypeAdminSchedule: {
            result = @"adminSchedules";
            break;
        }
        case OperationItemTypeArCopyGroup: {
            result = @"arCopyGroups";
            break;
        }
        case OperationItemTypeAssociation: {
            result = @"associations";
            break;
        }
        case OperationItemTypeBackupRestoreNode: {
            result = @"backupRestoreNodes";
            break;
        }
        case OperationItemTypeBaseTsmSchedule: {
            result = @"baseTsmSchedules";
            break;
        }
        case OperationItemTypeClientNode: {
            result = @"clientNodes";
            break;
        }
        case OperationItemTypeClientOptionSet: {
            result = @"clientOptionSets";
            break;
        }
        case OperationItemTypeClientSchedule: {
            result = @"clientSchedules";
            break;
        }
        case OperationItemTypeCollocationGroup: {
            result = @"collocationGroups";
            break;
        }
        case OperationItemTypeConnectedServer: {
            result = @"connectedServers";
            break;
        }
        case OperationItemTypeTsmDatabase: {
            result = @"tsmDatabases";
            break;
        }
        case OperationItemTypeTsmDatabaseSpaceTrigger: {
           // nothing
            break;
        }
        case OperationItemTypeTsmDatabaseBackupTrigger: {
            // nothing
            break;
        }
        case OperationItemTypeTsmDatabaseVolume: {
            result = @"tsmDatabaseVolumes";
            break;
        }
        case OperationItemTypeTsmDatabaseLog: {
            result = @"tsmDatabaseLogs";
            break;
        }
        case OperationItemTypeTsmDatabaseLogSpaceTrigger: {
            // nothing
            break;
        }
        case OperationItemTypeTsmDatabaseLogVolume: {
            result = @"tsmDatabaseLogVolumes";
            break;
        }
        case OperationItemTypeDatamover: {
            result = @"datamovers";
            break;
        }
        case OperationItemTypeDeviceclass: {
            result = @"deviceclasses";
            break;
        }
        case OperationItemTypeDomain: {
            result = @"domains";
            break;
        }
        case OperationItemTypeDrive: {
            result = @"drives";
            break;
        }
        case OperationItemTypeLibrary: {
            result = @"libraries";
            break;
        }
        case OperationItemTypeLibraryVolume: {
            result = @"libraryVolumes";
            break;
        }
        case OperationItemTypeManagementClass: {
            result = @"managementClasses";
            break;
        }
        case OperationItemTypePath: {
            result = @"paths";
            break;
        }
        case OperationItemTypePolicySet: {
            result = @"policySets";
            break;
        }
        case OperationItemTypeServerScript: {
            result = @"serverScripts";
            break;
        }
        case OperationItemTypeServerScriptCommand: {
            // nothing!
            break;
        }
        case OperationItemTypeStoragePool: {
            result = @"storagePools";
            break;
        }
        case OperationItemTypeStoragePoolVolume: {
            result = @"storagePoolVolumes";
            break;
        }
        case OperationItemTypeTsmAdministrator: {
            result = @"tsmAdministrators";
            break;
        }
        case OperationItemTypeTsmProcess: {
            result = @"tsmProcesses";
            break;
        }
        case OperationItemTypeTsmSession: {
            result = @"tsmSessions";
            break;
        }
        case OperationItemTypeStoragePoolSpaceTrigger: {
            result = @"storagePoolSpaceTriggers";
            break;
        }
        case OperationItemTypeServerOption: {
            result = @"serverOptions";
            break;
        }
        case OperationItemTypeServerGroup: {
            result = @"serverGroups";
            break;
        }
        case OperationItemTypeGroupMemberName:{
            result = @"serverGroups?members=true";
            break;
        }
        case OperationItemTypeGroupMember: {
            result = @"groupMembers";
            break;
        }
        case OperationItemTypeBuCopyGroup: {
            result = @"buCopyGroups";
            break;
        }
        case OperationItemTypeUnknown: {
            break;
        }
    }
    
    return result;
}

- (NSString *)ressourcePathForServer:(TsmServer *)server withPath:(NSString *)path {
    NSString *result = [serversRessourcePath stringByAppendingFormat:@"/%@/%@", server.serverId, path];
    return result;
}

#pragma mark - Request handling

- (void)cancelRequestWithRequestIdentifier:(id)requestIdentifier {
    RKRequest *request = [self.currentRequests
                          objectForKey:[NSNumber numberWithUnsignedInt:[requestIdentifier hash]]];
    [self.objectManager.requestQueue cancelRequest:request];
}

- (void)loadObjectsAtResourcePath:(NSString *)ressourcePath
                       withServer:(TsmServer *)server
                withRequestFilter:(RequestFilter *)requestFilter
                withRequestIdentifier:(id)requestIdentifier
                       usingBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError * error))block {
    if (requestFilter) {
        // check if we already have a "?"
        NSString *querySymbol = @"?";
        BOOL hasQuestionMark = (ressourcePath != nil
                                && [ressourcePath rangeOfString:querySymbol].length > 0);
        
        if (hasQuestionMark) {
            querySymbol = @"@";
        }

       NSMutableDictionary *queryParams = [[NSMutableDictionary alloc] init];
        
        if (requestFilter.pageSize > 0) {
            [queryParams setObject:[NSNumber numberWithInt:requestFilter.pageSize] forKey:@"pageSize"];
        }

        if (requestFilter.pageIndex > 0) {
            [queryParams setObject:[NSNumber numberWithInt:requestFilter.pageIndex] forKey:@"pageIndex"];
        }

        if (requestFilter.orderBy) {
            [queryParams setObject:
                                [NSString stringWithFormat:@"%@%@",
                                 requestFilter.orderBy,
                                 ((requestFilter.sortDirection == SortDirectionDescending) ? @" desc" : @"")
                                 ] forKey:@"orderby"];
        }
        
        if (requestFilter.filter.count > 0) {
            NSString *filterParts = @"";
            int counter = 0;
            for (NSString *key in requestFilter.filter) {
                counter++;
                id values = [requestFilter.filter objectForKey:key];
                NSString *val;
                if ([values isKindOfClass:[NSArray class]]) {
                    //e.g. owner="Server_2"|"Server_0"|"Server_1"
                    val = [values componentsJoinedByString:@"|"];
                } else {
                    val = values;
                }
                
                filterParts = [filterParts stringByAppendingFormat:@"%@=%@", key, val];
                
                if (counter < requestFilter.filter.count) {
                    filterParts = [filterParts stringByAppendingString:@","];
                }
            }
            
           [queryParams setObject:filterParts forKey:@"filter"];
        }
        
        ressourcePath = [NSString stringWithFormat:@"%@%@%@",
                        ressourcePath,
                        querySymbol,
                        [queryParams stringWithURLEncodedEntries]];
    }

    
    [self.objectManager loadObjectsAtResourcePath:ressourcePath usingBlock:^(RKObjectLoader *loader) {
        [self handleServiceCallWithLoader:loader server:server requestIdentifier:requestIdentifier usingBlock:block];
    }];
}

- (void)postObject:(NSObject *)object withServer:(TsmServer *)server requestIdentifier:(id)requestIdentifier
        usingBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError * error))block {

    [self.objectManager postObject:object usingBlock:^(RKObjectLoader *loader) {
        loader.targetObject = nil;
        [self handleServiceCallWithLoader:loader server:server requestIdentifier:requestIdentifier usingBlock:block];
    }];
}

- (void)handleServiceCallWithLoader:(RKObjectLoader *)loader
                             server:(TsmServer *)server
                  requestIdentifier:(id)requestIdentifier
                         usingBlock:(void (^)(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError * error))block {
    
    self.currentChallenge = nil;
    NSNumber *newIdentifier = [NSNumber numberWithUnsignedInt:[requestIdentifier hash]];
    
    // we need to cancel requests, therefore we must be save them temporary
    if (![self.currentRequests objectForKey:newIdentifier]) {
        [self.currentRequests setObject:loader forKey:newIdentifier];
    }
    
    loader.additionalHTTPHeaders = [[Session sharedSession] httpHeaders];
    loader.customAuthChallengeHandling = YES;
    //        loader.disableCertificateValidation = YES;
    
    __block BOOL needsAuthentication = NO;
    __block BOOL isErrorHandled = NO;
    
    //        NSString *token = [[SettingsStoreUserDefaults sharedStore] objectForKey:kAccessToken];
    //        if (!token) {
    //            loader.username = @"bdorn";
    //            loader.password = @"password";
    //            loader.authenticationType = RKRequestAuthenticationTypeHTTPBasic;
    //        } else {
    //            loader.additionalHTTPHeaders = [[NSDictionary alloc] initWithObjectsAndKeys:token,kAccessTokenHeader, nil];
    //        }
    
    loader.onCanAuthenticateAgainstProtectionSpace = ^(NSURLProtectionSpace *space) {
        XLog(@"onCanAuthenticateAgainstProtectionSpace : %@", [space authenticationMethod]);
        
#if TARGET_IPHONE_SIMULATOR
        if ([[space authenticationMethod] isEqualToString:NSURLAuthenticationMethodServerTrust]) {
            return YES;
        }
#endif
        BOOL result = [ChallengeHandler supportsProtectionSpace:space];
        XLog(@"%@ -> %d", [space authenticationMethod], result);
        return result;
    };
    
    loader.onDidReceiveAuthenticationChallenge = ^(NSURLAuthenticationChallenge *challenge) {
        XLog(@"onDidReceiveAuthenticationChallenge : %@", challenge);
        
#if TARGET_IPHONE_SIMULATOR
        NSURLProtectionSpace *protectionSpace = [challenge protectionSpace];
        NSString *authMethod = [protectionSpace authenticationMethod];
        if(authMethod == NSURLAuthenticationMethodServerTrust ) {
            [[challenge sender] useCredential:[NSURLCredential credentialForTrust:[protectionSpace serverTrust]] forAuthenticationChallenge:challenge];
            return;
        }
#endif
        
        XLog(@"didReceiveAuthenticationChallenge %@ %zd", [[challenge protectionSpace] authenticationMethod], (ssize_t) [challenge previousFailureCount]);
        
        assert(self.currentChallenge == nil);
        if ([challenge previousFailureCount] < 5) {
            self.currentChallenge = [ChallengeHandler handlerForChallenge:challenge parentViewController:
                                     [[[UIApplication sharedApplication] delegate] window].rootViewController];
            if (self.currentChallenge == nil) {
                [[challenge sender] continueWithoutCredentialForAuthenticationChallenge:challenge];
            } else {
                self.currentChallenge.delegate = self;
                [self.currentChallenge start];
            }
        } else {
            [[challenge sender] cancelAuthenticationChallenge:challenge];
        }
    };
    
    loader.onDidLoadResponse = ^(RKResponse *response) {
        [self.currentRequests removeObjectForKey:newIdentifier];
        
//        XLog(@"response.bodyAsString = %@", response.bodyAsString);
        
        //            NSString *authToken = [response.allHeaderFields objectForKey:kAccessTokenHeader];
        //            XLog(@"getting accesstoken : %@", authToken);
        //
        //            [[SettingsStoreUserDefaults sharedStore] setObject:authToken forKey:kAccessToken];
        //            [[SettingsStoreUserDefaults sharedStore] synchronize];
        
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
        //            XLog(@"objects = %@", objects);
        //            XLog(@"objects count = %d", objects.count);
        
        if (!needsAuthentication) {
            
            __block RequestResultStatus *resultStatus;
            
            // we had to make sure, that there is no status object elsewhere....
            NSArray *data = [objects filteredArrayUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
                if ([evaluatedObject isKindOfClass:[RequestResultStatus class]]) {
                    resultStatus = evaluatedObject;
                    return NO;
                }
                
                if ([evaluatedObject isKindOfClass:[BaseOperationItem class]]) {
                    ((BaseOperationItem *)evaluatedObject).server = server;
                    return YES;
                }
                
                return YES;
            }]];
            
            if (!resultStatus) {
                resultStatus = [[RequestResultStatus alloc] init];
                resultStatus.code = -1;
                resultStatus.message = @"undefined error.";
            }
            
            if (resultStatus.code != 1) {
                NSError *error = [NSError
                                  errorWithDomain:ERROR_DOMAIN
                                  code:resultStatus.code
                                  userInfo:[NSDictionary
                                            dictionaryWithObject:resultStatus.message
                                            forKey:NSLocalizedDescriptionKey]];
                
                block(nil, 0, 0, error);
                return;
            }
            
            block([data mutableCopy], resultStatus.maxRecordCount, resultStatus.maxFilteredRecordCount, nil);
        }
    };
    
    loader.onDidFailWithError = ^(NSError *error) {
        [self.currentRequests removeObjectForKey:newIdentifier];
        if (!needsAuthentication) {
            if (!isErrorHandled) {
//                XLog(@"Error:%@", error);
                block(nil, 0, 0, error);
                isErrorHandled = YES;
            }
        }
    };
}


#pragma mark * Authentication challenge UI

- (void)challengeHandlerDidFinish:(ChallengeHandler *)handler
// Called by the authentication challenge handler once the challenge is
// resolved.  We twiddle our internal state and then call the -resolve method
// to apply the challenge results to the NSURLAuthenticationChallenge.
{
    ChallengeHandler *challenge;
    assert(handler == self.currentChallenge);
    
    // We want to nil out currentChallenge because we've really done with this
    // challenge now and, for example, if the next operation kicks up a new
    // challenge, we want to make sure that currentChallenge is ready to receive
    // it.
    //
    // We want the challenge to hang around after we've nilled out currentChallenge,
    // so retain/autorelease it.
    
    challenge = self.currentChallenge;
    self.currentChallenge = nil;
    
    // If the credential isn't present, this will trigger a -connection:didFailWithError:
    // callback.
    XLog(@"resolve %@ -> %@", [[challenge.challenge protectionSpace] authenticationMethod], challenge.credential);

    [challenge resolve];
}


#pragma mark - Dummy Data

- (NSMutableArray *)dummyLocalServerList {
    NSMutableArray *result;
    NSData *myEncodedObject = [[SettingsStoreUserDefaults sharedStore]
                               objectForKey:klocalServerList];

    NSMutableArray *serverIds;
    if (myEncodedObject && [myEncodedObject isKindOfClass:[NSData class]]) {
        id unarchived = [NSKeyedUnarchiver unarchiveObjectWithData: myEncodedObject];
        if ([unarchived isKindOfClass:[NSMutableArray class]]) {
            serverIds = (NSMutableArray *) unarchived;
        }
    }
    
    if (serverIds) {
        // we have to get the real data from our server for these serverNames
        result = [self dummyServerListForServerIds:serverIds];
    }

    return result;
}

- (NSMutableArray *)dummyServerListForServerIds:(NSMutableArray *)serverIds {
    // DUMMY, at this point we must call our data server!
    NSMutableArray *serverList = [self dummyServerData];
    NSMutableArray *result = [[NSMutableArray alloc] init];

    // we have to go with serverIds here, because we need the same order as before
    for (NSString *serverId in serverIds) {
        for (TsmServer *server in serverList) {
            if ([Common string:server.serverId isEqualToString:serverId]) {
                [result addObject:server];
            }
        }
    }
    
    return result;
}

- (NSMutableArray *)dummyIdentifiersForServer:(TsmServer *)server {
    NSMutableArray *data = [[NSMutableArray alloc]init];
    for (int i = 10100; i < 70300; i = i + 100) {
        [data addObject:[[Capability alloc] initWithIdentifier:i]];
    }
    return data;
}

- (NSMutableArray *)dummyIdentifiersForServer:(TsmServer *)server
                            andOperationItems:(NSArray *)operationItems {
    
    NSMutableArray *data = [[NSMutableArray alloc]init];
    for (int i = 10100; i < 70300; i = i + 100) {
        for (int j = 1; j < 20; j++) {
            int num = i + j;
            [data addObject:[[Capability alloc] initWithIdentifier:num]];
        }
    }
    return data;
}

- (NSMutableArray *)dummyLibraryVolumesForServer:(TsmServer *)server {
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
            [libVol setLibraryName:[self stringWithString:@"Library Name" andCounter:0]];
        } else {
            [libVol setStatus:@"scratch"];                
        }
        
        [libVol setVolumeName:[self stringWithString:@"VolumeName" andCounter:10 * i]];                
        
        libVol.name = libVol.title;
        libVol.server = server;
        libVol.itemKeys = @{ @"Name" : libVol.name };
        
        [result addObject:libVol];
    }
    
    return result;
}

- (NSMutableArray *)dummyDrivesForServer:(TsmServer *)server {
    NSMutableArray *result = [[NSMutableArray alloc]init];
    for (int i = 0; i < 200; i++) {
        Drive *drive = [[Drive alloc] init];
        // list
        [drive setLibraryName:[self stringWithString:@"A_Library Name" andCounter:i]];
        [drive setDriveName:[self stringWithString:@"B_Drive Name" andCounter:i]];
        [drive setDeviceType:[self stringWithString:@"C_Device Typ" andCounter:30 * i]];
        [drive setElementId:40 * i];
        [drive setAcsDriveId:[self stringWithString:@"E_Acs Drive Id" andCounter:50 * i]];
        [drive setDriveSerial:[self stringWithString:@"F_Drive Serial" andCounter:60 * i]];
        [drive setDriveState:[self stringWithString:@"G_Drive State" andCounter:70 * i]];
        
        // rest
        [drive setReadFormats:[self stringWithString:@"H_Read Formats" andCounter:80 * i]];
        [drive setWriteFormats:[self stringWithString:@"I_Write Formats" andCounter:90 * i]];
        [drive setElementId:100 * i];
        [drive setAllocatedTo:[self stringWithString:@"K_Allocated to" andCounter:110 * i]];
        [drive setLastUpdateBy:[self stringWithString:@"L_Last Updated by" andCounter:120 *i]];
        [drive setLastUpdate:[NSDate date]];        
        [drive setCleaningFrequency:[self stringWithString:@"M_Cleaning Frequency" andCounter:130 * i]];        
        
        if (i % 3 == 0) {
            [drive setVolumeName:[self stringWithString:@"N_Volume Name" andCounter:140 * i]];
            [drive setOnline:@"Yes"];
        } else {
            [drive setOnline:@"No"];
        }
        
        drive.server = server;
        drive.name = drive.title;
        drive.itemKeys = @{ @"Name" : drive.name };
        
        [result addObject:drive];
    }
    return result;
}

- (NSMutableArray *)dummyLibrariesForServer:(TsmServer *)server {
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
        [library setWormScratchCat:(40 * i)];
        [library setAutolabel:[self stringWithString:@"Autolabel" andCounter:50 * i]];
        
        if (i % 3 == 0) {
            [library setShared:@"Yes"];
            [library setLanFree:@"No"];
            [library setObeyMountRetention:@"Yes"];
            [library setRelabelScratch:@"Yes"];
        } else {
            [library setShared:@"No"];
            [library setLanFree:@"Yes"];
            [library setObeyMountRetention:NO];             
            [library setRelabelScratch:NO];
        }

        [library setLastUpdateBy:[self stringWithString:@"Last Updated by" andCounter:120 *i]];
        [library setLastUpdate:[NSDate date]];        

        library.server = server;
        library.name = library.title;
        library.itemKeys = @{ @"Name" : library.name };
        
        [result addObject:library];
    }
    
    return result;
}

- (NSString *)stringWithString:(NSString *)string andCounter:(int)counter {
   return [NSString stringWithFormat:[string stringByAppendingString:@"_%d"], counter];
}

- (NSString *)dummyStringWithLength:(NSUInteger)length {
    NSString *result = @"";
    
    if ([self dummyDescription].length >= length) {
        result = [[self dummyDescription] substringWithRange:NSMakeRange(0, length)];
    } else {
        for (int i = 0; i < length; i++) {
            result = [result stringByAppendingString:@"A"];
            if (i + 1 <= length) {
                result = [result stringByAppendingString:@" "];
            }
        }
    }
    
    return result;
}

- (NSMutableArray *)dummyServerData {
    NSMutableArray *serverList = [[NSMutableArray alloc]init];
    for (int i = 0; i < 15; i++) {
        TsmServer *newServer = [[TsmServer alloc]init];
        [newServer setServerName:[NSString stringWithFormat:@"Server_%d", i]];
        [newServer setHostName:[NSString stringWithFormat:@"Host_%d", i]];
        
        if(i % 2 == 0){
            int randomServerRole = arc4random() %4;
            if (randomServerRole > 3 || randomServerRole <= 0) randomServerRole = 1;
            
            [newServer setRoles:[NSArray arrayWithObjects:[NSNumber numberWithInt:randomServerRole], nil]];
        }else {
            [newServer setRoles:[NSArray arrayWithObjects:
                                 [NSNumber numberWithInt:TsmServerRoleConfigurationManager],
                                 [NSNumber numberWithInt:TsmServerRoleEventServer],
                                 [NSNumber numberWithInt:TsmServerRoleLibraryManager], nil]];
        }
        
        if (i % 1 == 0) {
            [newServer setStatus:TsmServerStatusOK];        
        }
        
        if (i % 2 == 0) {
            [newServer setStatus:TsmServerStatusWarning];        
        }

        if (i % 5 == 0) {
               [newServer setStatus:TsmServerStatusError];        
        }
        
       [newServer setVersion:@"6.3"];
        
        if (i % 3 == 0) {
            [newServer setVersion:@"6.2"];
        }
        
        if (i % 2 == 0) {
            [newServer setVersion:@"5.5"];
        }

        newServer.hostName = [NSString stringWithFormat:@"%@(%@)", newServer.hostName, newServer.version];
        
        newServer.serverId = newServer.title;
        [serverList addObject:newServer];
    }

    return serverList;
}

- (NSString *)dummyDescription {
    return @"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce condimentum venenatis molestie. Aliquam pellentesque cursus augue eget ultricies. Donec gravida massa sit amet nisi lacinia vel semper libero hendrerit. Aenean eget diam vitae dui molestie commodo vel vitae sapien. Nullam at leo sed sapien dignissim convallis eget eleifend ipsum. Nunc ornare, diam eget faucibus adipiscing, tortor magna bibendum libero, ac hendrerit diam risus vitae diam. Donec elit enim, hendrerit eget adipiscing a, varius vel neque. Curabitur eget est nec arcu pellentesque pellentesque quis sit amet nunc. Proin velit risus, vehicula et venenatis laoreet, accumsan ac justo. Phasellus varius faucibus odio nec dapibus. Sed ac porttitor turpis. Morbi in nibh quis augue consequat hendrerit.";
}

- (NSMutableArray *)dummyServerActivity {
    NSMutableArray *result = [[NSMutableArray alloc]init];
    for (int i = 0; i < 20; i++) {
        ServerActivity *entry = [[ServerActivity alloc] init];
        
        entry.activityId = [NSString stringWithFormat:@"37%d00", i];
        entry.title = @"Lorem ipsum title";
        entry.activityDescription = [self dummyDescription];
        entry.serverActivityType = ServerActivityTypeProcess;
        entry.startDate = [[[NSDate alloc] init] description];
        
        if (i % 3 == 0) {
            entry.serverActivityType = ServerActivityTypeSession;
        }
        
        if (i % 4 == 0) {
            entry.serverActivityType = ServerActivityTypeRequest;
            entry.startDate = nil;
        }
        
        [result addObject:entry];
    }
    return result;
}

- (NSMutableArray *)dummyServerActivityMessages {
    NSMutableArray *result = [[NSMutableArray alloc]init];
    for (int i = 0; i < 50; i++) {
        ServerActivityLogMessage *entry = [[ServerActivityLogMessage alloc] init];
        
        entry.messageId = [NSString stringWithFormat:@"37%d00", i];
        entry.message = [self dummyDescription];
        entry.severity = @"I";
        entry.startDate = [[[NSDate alloc] init] description];
        
        //I, W, E, S or D
        if (i % 3 == 0) {
            entry.severity = @"W";
        }
        
        if (i % 4 == 0) {
            entry.severity = @"E";
        }

        if (i % 4 == 0) {
            entry.severity = @"S";
        }
        
        [result addObject:entry];
    }
    return result;
}

- (NSMutableArray *)dummyDatamoversForServer:(TsmServer *)server {
    NSMutableArray *result = [[NSMutableArray alloc]init];
    for (int i = 0; i < 200; i++) {
        Datamover *datamover = [[Datamover alloc] init];
        // list
        datamover.moverName = [self stringWithString:@"A_Mover Name" andCounter:20 * i];
        datamover.moverType = [self stringWithString:@"B_Mover Type" andCounter:20 * i];
        datamover.hLAddress = @"123";
        datamover.lLAddress = @"65300";
        datamover.userName = [self stringWithString:@"E_Username" andCounter:20 * i];
        datamover.dataFormat = [self stringWithString:@"F_Data format" andCounter:20 * i];
        
        // rest
        [datamover setLastUpdateBy:[self stringWithString:@"L_Last Updated by" andCounter:120 *i]];
        [datamover setLastUpdate:[NSDate date]];
        
        if (i % 3 == 0) {
            datamover.online = @"Yes";
        } else {
            datamover.online = @"No";
        }
        
        datamover.server = server;
        datamover.name = datamover.title;
        datamover.itemKeys = @{ @"Name" : datamover.name };
        
        [result addObject:datamover];
    }
    return result;
}


- (NSMutableArray *)dummyPathsForServer:(TsmServer *)server {
    NSMutableArray *result = [[NSMutableArray alloc]init];
    for (int i = 0; i < 200; i++) {
        Path *path = [[Path alloc] init];

        // list
        path.sourceName = [self stringWithString:@"Source Name" andCounter:20 * i];
        path.sourceType = [self stringWithString:@"Source Type" andCounter:20 * i];
        path.destinationName = [self stringWithString:@"Destination Name" andCounter:20 * i];
        path.destionationType = [self stringWithString:@"Destination Type" andCounter:20 * i];
        path.libraryName = [self stringWithString:@"Library Name" andCounter:10 * i];
        path.nodeName = [self stringWithString:@"Node Name" andCounter:20 * i];
        path.device = [self stringWithString:@"Device" andCounter:20 * i];
        path.externalManager = [self stringWithString:@"External Manager" andCounter:20 * i];
        path.lun = [self stringWithString:@"Lun" andCounter:20 * i];
        path.initiatorId = 20 * i;
        path.directory = [self stringWithString:@"Directory" andCounter:20 * i];
        
        // rest
        [path setLastUpdateBy:[self stringWithString:@"Last Updated by" andCounter:120 *i]];
        [path setLastUpdate:[NSDate date]];
        
        if (i % 3 == 0) {
            path.online = @"Yes";
        } else {
            path.online = @"No";
        }

        if (i % 2 == 0) {
            path.destionationType = @"DRive";
            path.sourceType = @"DATAMover";
        } else {
            path.destionationType = @"LIBRary";
            path.sourceType = @"SERVer";
        }

        path.server = server;
        path.name = path.title;
        path.itemKeys = @{ @"Name" : path.name };
        
        [result addObject:path];
    }
    return result;
}

- (StoragePool *)findStoragePoolWithName:(NSString *)name inArray:(NSArray *)array{
    NSPredicate *predicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
        StoragePool *storagePool = evaluatedObject;
        if ([storagePool.storagePoolName isEqualToString:name]) {
            return YES;
        }
        return NO;
    }];
    
    NSArray *filtered = [array filteredArrayUsingPredicate:predicate];
    StoragePool *result;
    if (filtered.count == 1) {
        result = [filtered objectAtIndex:0];
    }
    return result;
}

- (void)fillStoragePool:(StoragePool *)storagePool withDummyDataCounter:(int)i{
    storagePool.estimatedCapacity = [[NSDecimalNumber alloc] initWithDouble:20 * i];
    storagePool.spaceTriggerUtil = [[NSDecimalNumber alloc] initWithDouble:20 * i];
    storagePool.pctUtil = [[NSDecimalNumber alloc] initWithDouble:5.5 * i +1];
    storagePool.pctMigr = [[NSDecimalNumber alloc] initWithDouble:6.5 * i +1];
    storagePool.pctLogical = [[NSDecimalNumber alloc] initWithDouble:7.5 * i +1];
    storagePool.highMigPct = 10 * i+1;
    storagePool.lowMigPct = NSNotFound; //15 * i+1;
    storagePool.migrationProcesses = 20 * i+1;
    storagePool.maximumSizeThreshold = [[NSDecimalNumber alloc] initWithDouble:8.5 * i+1];
    storagePool.storagePoolDescription = [self dummyStringWithLength:100];
    storagePool.overflowLocation = [self dummyStringWithLength:100];
    storagePool.cache = [self stringWithString:@"Cache" andCounter:20 * i];
    storagePool.collocate = [self stringWithString:@"Collate" andCounter:20 * i];
    storagePool.reclamationThreshold = 30 * i+1;
    storagePool.maximumScratchVolumesAllowed = 40 * i+1;
    storagePool.numberOfScratchVolumesUsed = 50 * i+1;
    storagePool.delayPeriodForVolumeReuse = 60 * i+1;
    storagePool.migrationInProgess = [self stringWithString:@"Migr. In Progess" andCounter:20 * i];
    storagePool.amountMigrated = NSDecimalNumber.maximumDecimalNumber; //[[NSDecimalNumber alloc] initWithDouble:9.5 * i+1];
    storagePool.elapsedMigrationTime = 70 * i+1;
    storagePool.reclamationInProgress = [self stringWithString:@"Recl.In Progess" andCounter:20 * i];
    storagePool.migrationDelay = 80 * i+1;
    storagePool.migrationContinue = (i % 2) ? @"Yes" : @"No";
    storagePool.continueCopyOnError = (i % 2) ? @"Yes" : @"No";;
    storagePool.cRCData = (i % 2) ? @"Yes" : @"No";
    storagePool.reclamationProcesses = 90 * i+1;
    storagePool.offsiteReclamationLimit = [self stringWithString:@"Offsite Recl. Limit" andCounter:20 * i];
    storagePool.shredCount = 100 * i+1;
    storagePool.reclamationType = (i % 2) ? @"SNAPlock" : @"THRESHold";
}

- (StoragePool *)storagePoolWithName:(NSString *)name pooltype:(NSString *)pooltype dataFormat:(NSString *)dataFormat
                     deviceClassName:(NSString *)deviceClassName andDeviclassAccessStrategy:(DeviceClassAccessStrategie)deviceClassAccessStrategy {
    
    StoragePool *storagePool = [[StoragePool alloc] init];
    storagePool.storagePoolName = name;
    storagePool.name = storagePool.title;
    storagePool.storagePoolType = pooltype;
    storagePool.storagePoolDataFormat = dataFormat;
    storagePool.deviceClassName = deviceClassName;
    storagePool.deviceClassAccessStrategie = deviceClassAccessStrategy;
    
    return storagePool;
}

- (NSMutableArray *)dummyStoragePoolsForServer:(TsmServer *)server {
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    // Testable STGPool
    NSMutableArray *primaryStoragePools = [[NSMutableArray alloc] init];
    NSMutableArray *copyStoragePools = [[NSMutableArray alloc] init];
    NSMutableArray *activeDataStoragePools = [[NSMutableArray alloc] init];
    
    // primary
    // dataformat native and nonblock
    StoragePool *primaryStgPool = [self storagePoolWithName:@"Test_P_S_NATive" pooltype:@"PRimary" dataFormat:@"NATive" deviceClassName:@"3592" andDeviclassAccessStrategy:DeviceClassAccessStrategieSequential];
    [self fillStoragePool:primaryStgPool withDummyDataCounter:150471];
    primaryStgPool.reclamationType = @"SNAPlock";
    
    [primaryStoragePools addObject:primaryStgPool];
    [result addObject:primaryStgPool];
    
    primaryStgPool = [self storagePoolWithName:@"Test_P_R_NATive" pooltype:@"PRimary" dataFormat:@"NATive" deviceClassName:@"LTO" andDeviclassAccessStrategy:DeviceClassAccessStrategieRandom];
    [self fillStoragePool:primaryStgPool withDummyDataCounter:150471];
    primaryStgPool.reclamationType = @"THRESHold";
    
    [primaryStoragePools addObject:primaryStgPool];
    [result addObject:primaryStgPool];

    primaryStgPool = [self storagePoolWithName:@"Test_P_S_NONblock" pooltype:@"PRimary" dataFormat:@"NONblock" deviceClassName:@"FILE" andDeviclassAccessStrategy:DeviceClassAccessStrategieSequential];
    [self fillStoragePool:primaryStgPool withDummyDataCounter:150471];
    primaryStgPool.reclamationType = @"THRESHold";
    
    [primaryStoragePools addObject:primaryStgPool];
    [result addObject:primaryStgPool];
    
    primaryStgPool = [self storagePoolWithName:@"Test_P_R_NONblock" pooltype:@"PRimary" dataFormat:@"NONblock" deviceClassName:@"DISK" andDeviclassAccessStrategy:DeviceClassAccessStrategieRandom];
    [self fillStoragePool:primaryStgPool withDummyDataCounter:150471];
    primaryStgPool.reclamationType = @"THRESHold";
    
    [primaryStoragePools addObject:primaryStgPool];
    [result addObject:primaryStgPool];

    
    // dataformat !native and !nonblock
    primaryStgPool = [self storagePoolWithName:@"Test_P_S_NDMPDump" pooltype:@"PRimary" dataFormat:@"NDMPDump" deviceClassName:@"CARTRIDGE" andDeviclassAccessStrategy:DeviceClassAccessStrategieSequential];
    [self fillStoragePool:primaryStgPool withDummyDataCounter:150471];
    
    [primaryStoragePools addObject:primaryStgPool];
    [result addObject:primaryStgPool];
    
    primaryStgPool = [self storagePoolWithName:@"Test_P_R_NDMPDump" pooltype:@"PRimary" dataFormat:@"NDMPDump" deviceClassName:@"OPTICAL" andDeviclassAccessStrategy:DeviceClassAccessStrategieRandom];
    [self fillStoragePool:primaryStgPool withDummyDataCounter:150471];
    
    [primaryStoragePools addObject:primaryStgPool];
    [result addObject:primaryStgPool];
    
    primaryStgPool = [self storagePoolWithName:@"Test_P_S_NETAPPDump" pooltype:@"PRimary" dataFormat:@"NETAPPDump" deviceClassName:@"WORM" andDeviclassAccessStrategy:DeviceClassAccessStrategieSequential];
    [self fillStoragePool:primaryStgPool withDummyDataCounter:150471];
    
    [primaryStoragePools addObject:primaryStgPool];
    [result addObject:primaryStgPool];
    
    primaryStgPool = [self storagePoolWithName:@"Test_P_R_NETAPPDump" pooltype:@"PRimary" dataFormat:@"NETAPPDump" deviceClassName:@"REMOVABLEFILE" andDeviclassAccessStrategy:DeviceClassAccessStrategieRandom];
    [self fillStoragePool:primaryStgPool withDummyDataCounter:150471];
    
    [primaryStoragePools addObject:primaryStgPool];
    [result addObject:primaryStgPool];
    
    // dataformat CELERADump

    primaryStgPool = [self storagePoolWithName:@"Test_P_S_CELERADump" pooltype:@"PRimary" dataFormat:@"CELERADump" deviceClassName:@"DISK" andDeviclassAccessStrategy:DeviceClassAccessStrategieSequential];
    [self fillStoragePool:primaryStgPool withDummyDataCounter:150471];
    
    [primaryStoragePools addObject:primaryStgPool];
    [result addObject:primaryStgPool];
    
    primaryStgPool = [self storagePoolWithName:@"Test_P_R_CELERADump" pooltype:@"PRimary" dataFormat:@"CELERADump" deviceClassName:@"DISK" andDeviclassAccessStrategy:DeviceClassAccessStrategieRandom];
    [self fillStoragePool:primaryStgPool withDummyDataCounter:150471];
    
    [primaryStoragePools addObject:primaryStgPool];
    [result addObject:primaryStgPool];

    
    StoragePool *copyStgPool = [self storagePoolWithName:@"Test_C_S_NATive" pooltype:@"COpy" dataFormat:@"NATive" deviceClassName:@"DISK" andDeviclassAccessStrategy:DeviceClassAccessStrategieSequential];
    [self fillStoragePool:copyStgPool withDummyDataCounter:150471];
    [copyStoragePools addObject:copyStgPool];
    [result addObject:copyStgPool];
    
    copyStgPool = [self storagePoolWithName:@"Test_C_R_NATive" pooltype:@"COpy" dataFormat:@"NATive" deviceClassName:@"DISK" andDeviclassAccessStrategy:DeviceClassAccessStrategieRandom];
    [self fillStoragePool:copyStgPool withDummyDataCounter:150471];
    [copyStoragePools addObject:copyStgPool];
    [result addObject:copyStgPool];
    
    StoragePool *activeDataStgPool = [self storagePoolWithName:@"Test_AD_S_NATive" pooltype:@"ACTIVEdata" dataFormat:@"NATive" deviceClassName:@"FILE" andDeviclassAccessStrategy:DeviceClassAccessStrategieSequential];
    [self fillStoragePool:activeDataStgPool withDummyDataCounter:1504];
    [activeDataStoragePools addObject:activeDataStgPool];
    [result addObject:activeDataStgPool];
    
    activeDataStgPool = [self storagePoolWithName:@"Test_AD_R_NATive" pooltype:@"ACTIVEdata" dataFormat:@"NATive" deviceClassName:@"FILE" andDeviclassAccessStrategy:DeviceClassAccessStrategieRandom];
    [self fillStoragePool:activeDataStgPool withDummyDataCounter:1504];
    [activeDataStoragePools addObject:activeDataStgPool];
    [result addObject:activeDataStgPool];
    
    //  Devclass CENTERA
    copyStgPool = [self storagePoolWithName:@"Test_C_S_NATive_CENTERA" pooltype:@"COpy" dataFormat:@"NATive" deviceClassName:@"CENTERA" andDeviclassAccessStrategy:DeviceClassAccessStrategieSequential];
    [self fillStoragePool:copyStgPool withDummyDataCounter:150471];
    [copyStoragePools addObject:copyStgPool];
    [result addObject:copyStgPool];

    activeDataStgPool = [self storagePoolWithName:@"Test_AD_S_NATive_CENTERA" pooltype:@"ACTIVEdata" dataFormat:@"NATive" deviceClassName:@"CENTERA" andDeviclassAccessStrategy:DeviceClassAccessStrategieSequential];
    [self fillStoragePool:activeDataStgPool withDummyDataCounter:1504];
    [activeDataStoragePools addObject:activeDataStgPool];
    [result addObject:activeDataStgPool];
    
    primaryStgPool = [self storagePoolWithName:@"Test_P_S_NATive_CENTERA" pooltype:@"PRimary" dataFormat:@"NATive" deviceClassName:@"CENTERA" andDeviclassAccessStrategy:DeviceClassAccessStrategieSequential];
    [self fillStoragePool:primaryStgPool withDummyDataCounter:150471];
    
    [primaryStoragePools addObject:primaryStgPool];
    [result addObject:primaryStgPool];
    
    copyStgPool = [self storagePoolWithName:@"Test_C_R_NATive_CENTERA" pooltype:@"COpy" dataFormat:@"NATive" deviceClassName:@"CENTERA" andDeviclassAccessStrategy:DeviceClassAccessStrategieRandom];
    [self fillStoragePool:copyStgPool withDummyDataCounter:150471];
    [copyStoragePools addObject:copyStgPool];
    [result addObject:copyStgPool];
    
    activeDataStgPool = [self storagePoolWithName:@"Test_AD_R_NATive_CENTERA" pooltype:@"ACTIVEdata" dataFormat:@"NATive" deviceClassName:@"CENTERA" andDeviclassAccessStrategy:DeviceClassAccessStrategieRandom];
    [self fillStoragePool:activeDataStgPool withDummyDataCounter:1504];
    [activeDataStoragePools addObject:activeDataStgPool];
    [result addObject:activeDataStgPool];
    
    primaryStgPool = [self storagePoolWithName:@"Test_P_R_NATive_CENTERA" pooltype:@"PRimary" dataFormat:@"NATive" deviceClassName:@"CENTERA" andDeviclassAccessStrategy:DeviceClassAccessStrategieRandom];
    [self fillStoragePool:primaryStgPool withDummyDataCounter:150471];
    
    [primaryStoragePools addObject:primaryStgPool];
    [result addObject:primaryStgPool];
    
    //  Devclass FILE
    copyStgPool = [self storagePoolWithName:@"Test_C_S_NATive_FILE" pooltype:@"COpy" dataFormat:@"NATive" deviceClassName:@"FILE" andDeviclassAccessStrategy:DeviceClassAccessStrategieSequential];
    [self fillStoragePool:copyStgPool withDummyDataCounter:150471];
    [copyStoragePools addObject:copyStgPool];
    [result addObject:copyStgPool];
    
    activeDataStgPool = [self storagePoolWithName:@"Test_AD_S_NATive_FILE" pooltype:@"ACTIVEdata" dataFormat:@"NATive" deviceClassName:@"FILE" andDeviclassAccessStrategy:DeviceClassAccessStrategieSequential];
    [self fillStoragePool:activeDataStgPool withDummyDataCounter:1504];
    [activeDataStoragePools addObject:activeDataStgPool];
    [result addObject:activeDataStgPool];
    
    primaryStgPool = [self storagePoolWithName:@"Test_P_S_NATive_FILE" pooltype:@"PRimary" dataFormat:@"NATive" deviceClassName:@"FILE" andDeviclassAccessStrategy:DeviceClassAccessStrategieSequential];
    [self fillStoragePool:primaryStgPool withDummyDataCounter:150471];
    
    [primaryStoragePools addObject:primaryStgPool];
    [result addObject:primaryStgPool];
    
    copyStgPool = [self storagePoolWithName:@"Test_C_R_NATive_FILE" pooltype:@"COpy" dataFormat:@"NATive" deviceClassName:@"FILE" andDeviclassAccessStrategy:DeviceClassAccessStrategieRandom];
    [self fillStoragePool:copyStgPool withDummyDataCounter:150471];
    [copyStoragePools addObject:copyStgPool];
    [result addObject:copyStgPool];
    
    activeDataStgPool = [self storagePoolWithName:@"Test_AD_R_NATive_DISK" pooltype:@"ACTIVEdata" dataFormat:@"NATive" deviceClassName:@"DISK" andDeviclassAccessStrategy:DeviceClassAccessStrategieRandom];
    [self fillStoragePool:activeDataStgPool withDummyDataCounter:1504];
    [activeDataStoragePools addObject:activeDataStgPool];
    [result addObject:activeDataStgPool];
    
    primaryStgPool = [self storagePoolWithName:@"Test_P_R_NATive_DISK" pooltype:@"PRimary" dataFormat:@"NATive" deviceClassName:@"DISK" andDeviclassAccessStrategy:DeviceClassAccessStrategieRandom];
    [self fillStoragePool:primaryStgPool withDummyDataCounter:150471];
    
    [primaryStoragePools addObject:primaryStgPool];
    [result addObject:primaryStgPool];
    
    
    //
    // Random dummy STGPools
    //
    for (int i = 0; i < 30; i++) {
        StoragePool *storagePool = [[StoragePool alloc] init];
        
        // list
        storagePool.storagePoolName = [self stringWithString:@"StoragePool" andCounter:20 * i];
        
        [self fillStoragePool:storagePool withDummyDataCounter:i];

//        storagePool.nextStoragePool =
//        storagePool.reclaimStoragePool =
//        storagePool.cpyStoragePools =
//        storagePool.activeDataPools =

        // TBD:
/*
        DUP_DATA_NOTSTORED	Duplicate Data Not Stored	ab TSM 6.1
        DEUP_CLIENTDATA	Contains data deduplicated by clients?	ab TSM 6.2
*/
        
        NSString *dataFormat = @"";
        NSString *pooltype = @"";
        
        if (i % 5 == 0) {
            dataFormat = @"NONblock";
        } else  if (i % 7 == 0) {
            dataFormat = @"NETAPPDump";
        } else if (i % 9 == 0) {
            dataFormat = @"CELERADump";
        } else  if (i % 14 == 0) {
            dataFormat = @"NDMPDump";
        } else {
            dataFormat = @"NATive";
        }
        
        if (i % 2 == 0) {
            pooltype = @"PRimary";
        } else  if (i % 3 == 0) {
            pooltype = @"COpy";
        } else {
            pooltype = @"ACTIVEdata";
        }
        
        if(i % 2 == 0) {
            storagePool.access = @"READOnly";
        } else  if (i % 7 == 0) {
            storagePool.access = @"UNAVailable";
        } else {
            storagePool.access = @"READWrite";
        }

        /*
         AUTOCOPY	Autocopy Mode	ab TSM 6.2
         None
         CLient
         MIGRation
         All
         */
        if(i % 2 == 0) {
            storagePool.autoCopy = @"MIGRation";
        } else  if (i % 3 == 0) {
            storagePool.autoCopy = @"CLient";
        } else  if (i % 7 == 0) {
            storagePool.autoCopy = @"All";
        } else {
            storagePool.autoCopy = @"None";
        }
        
        /* DEDUP_DATA	Deduplicate Data	ab TSM 6.1
         Yes
         No
         */
        if(i % 2 == 0) {
            storagePool.deDuplicateData = @"Yes";
        } else {
            storagePool.deDuplicateData = @"No";
        }
        
        /* DUPPROCESS	Processes for Identifying Duplicates ab TSM 6.1 */
        storagePool.identifyProcess = 100 * i+1;
        
        storagePool.storagePoolDataFormat = dataFormat;
        storagePool.storagePoolType = pooltype;

        if (i % 5 == 0) {
            storagePool.deviceClassAccessStrategie = DeviceClassAccessStrategieSequential;
            storagePool.storagePoolName = [NSString stringWithFormat:@"%@_S", storagePool.storagePoolName];
        } else {
            storagePool.deviceClassAccessStrategie = DeviceClassAccessStrategieRandom;
            storagePool.storagePoolName = [NSString stringWithFormat:@"%@_R", storagePool.storagePoolName];
        }
        
//        storagePool.deviceClassName = [self stringWithString:@"Dev. Class Name" andCounter:20 * i];
        
        storagePool.deviceClassName = @"DISK";
        
        if (i % 9 == 0) {
            storagePool.deviceClassName = @"CENTERA";
        } else {
            storagePool.deviceClassName = @"FILE";
        }

        storagePool.lastUpdateBy = [self stringWithString:@"Last Updated by" andCounter:120 *i];
        storagePool.lastUpdate = [NSDate date];
        
        storagePool.server = server;
        storagePool.name = storagePool.title;
        storagePool.itemKeys = @{ @"Name" : storagePool.name };
        
        [result addObject:storagePool];
    }
    return result;
}

- (void)fillStoragePoolVolume:(StoragePoolVolume *)volume withDummyDataCounter:(int)i{
    volume.beginReclaimPeriod = [[NSDate alloc]init];
    volume.dateBecamePending = [[NSDate alloc]init];
    volume.dateLastRead = [[NSDate alloc]init];
    volume.dateLastWritten = [[NSDate alloc]init];
    volume.driveEncryptionKeyManager = [self stringWithString:@"DriveEncryptionKeyManager" andCounter:20 * i];
    volume.endReclaimPeriod = [[NSDate alloc]init];
    volume.estimatedCapacity = [[NSDecimalNumber alloc] initWithDouble:5.5 * i +1];
    volume.errorState = [self stringWithString:@"ErrorState" andCounter:20 * i];
    volume.errorState = [self stringWithString:@"ErrorState" andCounter:20 * i];
    volume.lastUpdateBy = [self stringWithString:@"Last Updated by" andCounter:20 *i];
    volume.lastUpdate = [NSDate date];
    volume.mvsLanfreeCapable = [self stringWithString:@"MvsLanfreeCapable" andCounter:20 *i];
    volume.numberOfReadErrors = i;
    volume.numberOfTimesMounted = i;
    volume.numberOfWritableSides = i;
    volume.numberOfWriteErrors = i;
    volume.pctReclaimableSpace = [[NSDecimalNumber alloc] initWithDouble:2.5 * i +1];
    volume.pctUtil = [[NSDecimalNumber alloc] initWithDouble:2.1 * i +1];
    volume.scaledCapacityApplied = i;
    volume.scratchVolume = [self stringWithString:@"ScratchVolume" andCounter:20 *i];
    volume.volumeLocation = [self stringWithString:@"VolumeLocation" andCounter:20 *i];
    volume.volumeStatus = [self stringWithString:@"VolumeStatus" andCounter:20 *i];
    volume.writePassNumber = i;
       
    if(i % 2 == 0) {
        volume.volumeStatus = @"OFFLINE";
        volume.access = @"READONLY";
    } else  if (i % 3 == 0) {
        volume.volumeStatus = @"PENDING";
        volume.access = @"UNAVAILABLE";
    } else  if (i % 7 == 0) {
        volume.volumeStatus = @"FULL";
        volume.access = @"OFFSITE";
    } else {
        volume.volumeStatus = @"ONLINE";
        volume.access = @"READWRITE";
    }
}

- (StoragePoolVolume *)storagePoolVolumeWithName:(NSString *)name
                                     storagePool:(StoragePool *)storagePool{
    
    StoragePoolVolume *volume = [[StoragePoolVolume alloc] init];
    volume.volumeName = name;
    volume.storagePoolName = storagePool.storagePoolName;
    volume.deviceClassName = storagePool.deviceClassName;
    volume.storagePool = storagePool;
    
    return volume;
}

- (NSMutableArray *)dummyStoragePoolVolumesForServer:(TsmServer *)server andStoragePool:(StoragePool *)storagePool{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    //
    // Random dummy STGPoolVolumes for Test_P_S_NATive
    //
    for (int i = 0; i < 30; i++) {
        StoragePoolVolume *testStoragePoolVolume = [self storagePoolVolumeWithName:[NSString stringWithFormat:@"Test_Vol%d:STG:%@", i, storagePool.storagePoolName] storagePool:storagePool];
        [self fillStoragePoolVolume:testStoragePoolVolume withDummyDataCounter:i];
        
        testStoragePoolVolume.server = server;
        testStoragePoolVolume.name = testStoragePoolVolume.title;
        testStoragePoolVolume.itemKeys = @{ @"Name" : [self stringWithString:testStoragePoolVolume.volumeName andCounter:20 *i] };
        
        [result addObject:testStoragePoolVolume];
    }

    return result;
}

- (NSMutableArray *)dummyStoragePoolSpaceTriggersForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    for (int i = 0; i < 30; i++) {
        StoragePoolSpaceTrigger *testSpaceTrigger = [[StoragePoolSpaceTrigger alloc] init];
        // first is "DEFAULT" trigger
        if (i > 0) {
            testSpaceTrigger.storagePoolName = @"Test_P_S_NONblock";
        }
        
        testSpaceTrigger.name = [NSString stringWithFormat:@"Test_ST%d:STG:%@", i, testSpaceTrigger.storagePoolName];

        testSpaceTrigger.fullPercentage = i;
        testSpaceTrigger.expansionPercentage = i;
        testSpaceTrigger.expansionPrefix = [self stringWithString:@"ExpansionPrefix" andCounter:20 *i];
        testSpaceTrigger.lastUpdateBy = [self stringWithString:@"Last Updated by" andCounter:20 *i];
        testSpaceTrigger.lastUpdate = [NSDate date];
        
        if (i % 2 == 0) {
            testSpaceTrigger.deviceClassName = @"DISK";
        } else {
            testSpaceTrigger.deviceClassName = @"FILE";
        }
        
        // first is "DEFAULT" trigger
        if (i > 0) {
            testSpaceTrigger.deviceClassName = @"";
        }

        testSpaceTrigger.server = server;
        testSpaceTrigger.name = testSpaceTrigger.title;
        NSString *testString = (testSpaceTrigger.storagePoolName) ? testSpaceTrigger.storagePoolName : @"DEFAULT";
        testSpaceTrigger.itemKeys = @{ @"Name" : [self stringWithString:testString andCounter:20 *i] };
        
        [result addObject:testSpaceTrigger];
    }

    return result;
}

- (NSMutableArray *)dummyTsmDatabasesForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    for (int i = 1; i < 2; i++) {
        TsmDatabase *testDatabase = [[TsmDatabase alloc] init];
        
        testDatabase.availableSpace = i * 20;
        testDatabase.assignedCapacity = i * 20;
        testDatabase.backupChangedMB = [[NSDecimalNumber alloc] initWithDouble:2.1 * i +1];
        testDatabase.backupChangedPct = [[NSDecimalNumber alloc] initWithDouble:2.1 * i +1];
        testDatabase.backupRunning = @"NO";
        testDatabase.backupType = @"?";
        testDatabase.bufferPoolPages = [[NSDecimalNumber alloc] initWithDouble:2.1 * i +1];
        testDatabase.cacheHitPct = [[NSDecimalNumber alloc] initWithDouble:2.1 * i +1];
        testDatabase.cacheWaitPct = [[NSDecimalNumber alloc] initWithDouble:2.1 * i +1];
        testDatabase.dbReorgEst = i;
        testDatabase.dbReorgEstTime = [[NSDate alloc]init];
        testDatabase.lastBackupDate = [[NSDate alloc]init];
        testDatabase.maximumExtension = i;
        testDatabase.maximumReduction = i;
        testDatabase.maxPctUtil = [[NSDecimalNumber alloc] initWithDouble:2.1 * i +1];
        testDatabase.numberBackupIncrementals = i;
        testDatabase.pageSize = i;
        testDatabase.pctUtil = [[NSDecimalNumber alloc] initWithDouble:2.1 * i +1];
        testDatabase.permPageLimit = i;
        testDatabase.physicalVolumes = i;
        testDatabase.totalBufferRequests = [[NSDecimalNumber alloc] initWithDouble:2.1 * i +1];
        testDatabase.totalUsablePages = i;
        testDatabase.usedPages = i;
        testDatabase.usedPermPages = i;
    
        if ([Common string:server.serverName isEqualToString:@"Server_2"]) {
            // dbbackuptrigger
            testDatabase.deviceclass = @"DRIVE";
            testDatabase.logFullPct = 32;
            testDatabase.incrementalDeviceclass = @"FILE";
            testDatabase.numberBackupIncrementals = 7;
            testDatabase.minInterval = 9999;
            testDatabase.minLogFree = 99;
            testDatabase.backupTriggerExists = YES;
            
            //spacetrigger
            testDatabase.fullPercentage = 99;
            testDatabase.expansionPercentage = 100;
            testDatabase.expansionPrefix = @"/idont/know";
            testDatabase.maximumSize = 13000;
            testDatabase.mirrorPrefix1 = @"somePrefix";
            testDatabase.mirrorPrefix2 = @"someOtherPrefix";

            testDatabase.spaceTriggerExists = YES;
        }
        
        testDatabase.server = server;
        testDatabase.name = testDatabase.title;
        testDatabase.itemKeys = @{ @"Name" : testDatabase.name };
        
        [result addObject:testDatabase];
    }
    
    return result;
}

- (NSMutableArray *)dummyTsmDatabaseLogsForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    for (int i = 0; i < 1; i++) {
        TsmDatabaseLog *testDatabaseLog = [[TsmDatabaseLog alloc] init];
        testDatabaseLog.assignedCapacity = i;
        testDatabaseLog.availableSpace = i;
        testDatabaseLog.consumptionResetDate = [[NSDate alloc]init];
        testDatabaseLog.cumulativeConsumtion = [[NSDecimalNumber alloc] initWithDouble:2.1 * i +1];
        testDatabaseLog.logPoolPages = i;
        testDatabaseLog.logPoolPctUtil = [[NSDecimalNumber alloc] initWithDouble:2.1 * i +1];
        testDatabaseLog.logPoolPctWait = [[NSDecimalNumber alloc] initWithDouble:2.1 * i +1];
        testDatabaseLog.maximumExtension = i;
        testDatabaseLog.maximumReduction = i;
        testDatabaseLog.maxPctUtil = [[NSDecimalNumber alloc] initWithDouble:2.1 * i +1];
        testDatabaseLog.pageSize = i;
        testDatabaseLog.pctUtil = [[NSDecimalNumber alloc] initWithDouble:2.1 * i +1];
        testDatabaseLog.physicalVolumes = i;
        testDatabaseLog.spaceTriggerExists = (i % 2 == 0) ? i : 0;
        testDatabaseLog.totalUsablePages = i;
        testDatabaseLog.usedPages = i;
        
        if ([Common string:server.serverName isEqualToString:@"Server_2"]) {
            //spacetrigger
            testDatabaseLog.fullPercentage = 99;
            testDatabaseLog.expansionPercentage = 100;
            testDatabaseLog.expansionPrefix = @"/idont/know";
            testDatabaseLog.maximumSize = 13000;
            testDatabaseLog.mirrorPrefix1 = @"somePrefix";
            testDatabaseLog.mirrorPrefix2 = @"someOtherPrefix";
            testDatabaseLog.spaceTriggerExists = YES;
        }
        
        testDatabaseLog.server = server;
        testDatabaseLog.name = testDatabaseLog.title;
        testDatabaseLog.itemKeys = @{ @"Name" : [self stringWithString:testDatabaseLog.name andCounter:20 *i]  };
        
        [result addObject:testDatabaseLog];
    }
    
    return result;
}

- (NSMutableArray *)dummyTsmDatabaseVolumesForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    for (int i = 0; i < 30; i++) {
        TsmDatabaseVolume *testDatabaseVolume = [[TsmDatabaseVolume alloc] init];
        testDatabaseVolume.allocatedSpace = i;
        testDatabaseVolume.availableSpace = i;
        testDatabaseVolume.cpy1Name = [self stringWithString:@"CopyName1_" andCounter:20 *i];
        testDatabaseVolume.cpy1Status = [self stringWithString:@"Status1_" andCounter:20 *i];
        testDatabaseVolume.cpy2Name = [self stringWithString:@"CopyName2_" andCounter:20 *i];
        testDatabaseVolume.cpy2Status = [self stringWithString:@"Status2_" andCounter:20 *i];
        testDatabaseVolume.cpy3Name = [self stringWithString:@"CopyName3_" andCounter:20 *i];
        testDatabaseVolume.cpy3Status = [self stringWithString:@"Status3_" andCounter:20 *i];
        testDatabaseVolume.freeSpace = i;
        
        testDatabaseVolume.server = server;
        testDatabaseVolume.name = testDatabaseVolume.title;
        testDatabaseVolume.itemKeys = @{ @"Name" : [self stringWithString:testDatabaseVolume.name andCounter:20 *i]  };
        
        [result addObject:testDatabaseVolume];
    }
    
    return result;
}

- (NSMutableArray *)dummyTsmDatabaseLogVolumesForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    for (int i = 0; i < 30; i++) {
        TsmDatabaseLogVolume *testDatabaseLogVolume = [[TsmDatabaseLogVolume alloc] init];
        testDatabaseLogVolume.allocatedSpace = i;
        testDatabaseLogVolume.availableSpace = i;
        testDatabaseLogVolume.cpy1Name = [self stringWithString:@"CopyName1_" andCounter:20 *i];
        testDatabaseLogVolume.cpy1Status = [self stringWithString:@"Status1_" andCounter:20 *i];
        testDatabaseLogVolume.cpy2Name = [self stringWithString:@"CopyName2_" andCounter:20 *i];
        testDatabaseLogVolume.cpy2Status = [self stringWithString:@"Status2_" andCounter:20 *i];
        testDatabaseLogVolume.cpy3Name = [self stringWithString:@"CopyName3_" andCounter:20 *i];
        testDatabaseLogVolume.cpy3Status = [self stringWithString:@"Status3_" andCounter:20 *i];
        testDatabaseLogVolume.freeSpace = i;
        
        testDatabaseLogVolume.server = server;
        testDatabaseLogVolume.name = testDatabaseLogVolume.title;
        testDatabaseLogVolume.itemKeys = @{ @"Name" : [self stringWithString:testDatabaseLogVolume.name andCounter:20 *i]  };
        
        [result addObject:testDatabaseLogVolume];
    }
    
    return result;
}

- (NSMutableArray *)dummyDeviceclassesForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    for (int i = 0; i < 30; i++) {
        Deviceclass *testDeviceclass = [[Deviceclass alloc] init];
        testDeviceclass.deviceClassAccessStrategie = (i % 2 == 0) ? DeviceClassAccessStrategieSequential : DeviceClassAccessStrategieRandom;
        testDeviceclass.deviceClassName = (i % 2 == 0) ? @"DISK" : @"FILE";
        testDeviceclass.deviceType = [self stringWithString:@"DeviceType" andCounter:20 *i];
        testDeviceclass.directory = [self stringWithString:@"Directory" andCounter:20 *i];
        testDeviceclass.driveEncryption = [self stringWithString:@"DriveEncryption" andCounter:20 *i];
        testDeviceclass.format = [self stringWithString:@"Format" andCounter:20 *i];
        testDeviceclass.hLAddress = [self stringWithString:@"HLAddress" andCounter:20 *i];
        testDeviceclass.lastUpdate = [[NSDate alloc]init];
        testDeviceclass.lastUpdateBy = [self stringWithString:@"LastUpdateBy" andCounter:20 *i];
        testDeviceclass.libraryName = [self stringWithString:@"LibraryName" andCounter:20 *i];
        testDeviceclass.minimumCapacity = [self stringWithString:@"MinimumCapacity" andCounter:20 *i];
        testDeviceclass.mountLimit = [self stringWithString:@"MountLimit" andCounter:20 *i];
        testDeviceclass.mountRetention = [self stringWithString:@"MountRetention" andCounter:20 *i];
        testDeviceclass.mountWait = i;
        testDeviceclass.prefix = [self stringWithString:@"Prefix" andCounter:20 *i];
        testDeviceclass.retryInterval = i;
        testDeviceclass.retryPeriod = i;
        testDeviceclass.scaledCapacity = i;
        testDeviceclass.serverName = server.serverName;
        testDeviceclass.storagePoolCount = i;
        testDeviceclass.worm = [self stringWithString:@"Worm" andCounter:20 *i];
        
        
        if (i % 3 == 0) {
            testDeviceclass.deviceClassName = @"CENTERA";
        }
        
        if (i % 9 == 0) {
            testDeviceclass.deviceClassName = @"NAS";
        }
        
        testDeviceclass.server = server;
        testDeviceclass.name = testDeviceclass.title;
        testDeviceclass.itemKeys = @{ @"Name" : [self stringWithString:testDeviceclass.name andCounter:20 *i]  };
        
        [result addObject:testDeviceclass];
    }
    
    return result;
}

- (NSMutableArray *)dummyAdminSchedulesForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    for (int i = 0; i < 30; i++) {
        AdminSchedule *testAdminSchedule = [[AdminSchedule alloc] init];
        testAdminSchedule.active = (i % 2 == 0) ? @"Yes": @"No";
        testAdminSchedule.command = [self stringWithString:@"Command" andCounter:20 *i];
        testAdminSchedule.dayOfMonth = @"Friday";
        testAdminSchedule.dayOfWeek = @"Firday";
        testAdminSchedule.duration = i;
        testAdminSchedule.durationUnits = [self stringWithString:@"DurationUnits" andCounter:20 *i];
        testAdminSchedule.expiration = [[NSDate alloc] init];
        testAdminSchedule.lastUpdate = [[NSDate alloc] init];
        testAdminSchedule.lastUpdateBy = [self stringWithString:@"LastUpdateBy" andCounter:20 *i];
        testAdminSchedule.month = @"April";
        testAdminSchedule.period = i;
        testAdminSchedule.periodUnits = [self stringWithString:@"PeriodUnits" andCounter:20 *i];
        testAdminSchedule.priority = i;
        testAdminSchedule.profile = [self stringWithString:@"Profil" andCounter:20 *i];
        testAdminSchedule.scheduleDescription =  [self dummyStringWithLength:100];
        testAdminSchedule.scheduleName = [self stringWithString:@"ScheduleName" andCounter:20 *i];
        testAdminSchedule.scheduleStyle = [self stringWithString:@"ScheduleStyle" andCounter:20 *i];
        testAdminSchedule.startDate = [[NSDate alloc] init];
        testAdminSchedule.startTime = [[NSDate alloc] init];
        testAdminSchedule.weekOfMonth = @"First";
        
        testAdminSchedule.server = server;
        testAdminSchedule.name = testAdminSchedule.title;
        testAdminSchedule.itemKeys = @{ @"Name" : [self stringWithString:testAdminSchedule.name andCounter:20 *i]  };
        
        [result addObject:testAdminSchedule];
    }
    
    return result;
}

- (NSMutableArray *)dummyServerScriptsForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    for (int i = 0; i < 30; i++) {
        ServerScript *testItem = [[ServerScript alloc] init];
        testItem.scriptName = [self stringWithString:@"ScriptName" andCounter:20 *i];
        
        testItem.server = server;
        testItem.name = testItem.title;
        testItem.itemKeys = @{ @"Name" : [self stringWithString:testItem.name andCounter:20 *i]  };
        
        [result addObject:testItem];
    }
    
    return result;
}

- (NSMutableArray *)dummyServerOptionsForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    NSMutableArray *options = [[NSMutableArray alloc]
    initWithObjects:
            @"ADMINCOMMTIMEOUT",
            @"ADMINIDLETIMEOUT",
            @"BUFPOOLSIZE",
            @"CHECKTAPEPOS",
            @"CLIENTDEDUPTXNLIMIT",
            @"COMMTIMEOUT",
            @"DEDUPTIER2FILESIZE",
            @"DEDUPTIER3FILESIZE",
            @"DEDUPREQUIRESBACKUP",
            @"DNSLOOKUP",
            @"EXPINTERVAL",
            @"EXPQUIET",
            @"IDLETIMEOUT",
            @"LOGWARNFULLPERCENT",
            @"MAXSESSIONS",
            @"MOVEBATCHSIZE",
            @"MOVESIZETHRESH",
            @"NDMPPREFDATAINTERFACE",
            @"NUMBERFORMAT",
            @"RECLAIMDELAY",
            @"RECLAIMPERIOD",
            @"RESOURCETIMEOUT",
            @"RESTOREINTERVAL",
            @"RETENTIONEXTENSION",
            @"SANDISCOVERY",
            @"SANREFRESHTIME",
            @"SERVERDEDUPTXNLIMIT",
            @"SHREDDING",
            @"THROUGHPUTDATATHRESHOLD",
            @"THROUGHPUTTIMETHRESHOLD",
            @"TXNGROUPMAX",
            @"ATESTOPTION1",
            @"ATESTOPTION2",
         nil];
    
    
    for (int i = 0; i < options.count; i++) {
        ServerOption *testItem = [[ServerOption alloc] init];
        testItem.optionName = [options objectAtIndex:i];
        testItem.optionValue = @"some value";
        testItem.server = server;
        testItem.name = testItem.title;
        testItem.itemKeys = @{ @"Name" : [self stringWithString:testItem.name andCounter:20 *i]  };
        
        [result addObject:testItem];
    }
    
    return result;
}

- (NSMutableArray *)dummyServerGroupsForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    NSMutableArray *dummyMember = [self dummyGroupMembersForServer:server];
    
    for (int i = 0; i < 30; i++) {
        ServerGroup *testItem = [[ServerGroup alloc] init];
        testItem.groupName = [self stringWithString:@"groupName" andCounter:20 *i];
        testItem.groupDescription = [self dummyDescription];
        
        NSRange theRange;
        theRange.location = i;
        theRange.length = (i + 2 < 30) ? 2 : 1;
        
        testItem.groupMembers = [dummyMember subarrayWithRange:theRange];
        
        testItem.lastUpdateBy = [self stringWithString:@"Last Updated by" andCounter:20 *i];
        testItem.lastUpdate = [NSDate date];

        testItem.server = server;
        testItem.name = testItem.title;
        testItem.itemKeys = @{ @"Name" : [self stringWithString:testItem.name andCounter:20 *i]  };
        
        [result addObject:testItem];
    }
    
    return result;
}

- (NSMutableArray *)dummyGroupMembersForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    for (int i = 0; i < 30; i++) {
        GroupMember *testItem = [[GroupMember alloc] init];
        testItem.memberName = [self stringWithString:@"memberName" andCounter:20 *i];
        testItem.groupName = [self stringWithString:@"groupName" andCounter:20 *i];
        
        testItem.lastUpdateBy = [self stringWithString:@"Last Updated by" andCounter:120 *i];
        testItem.lastUpdate = [NSDate date];
        
        testItem.server = server;
        testItem.name = testItem.title;
        testItem.itemKeys = @{ @"Name" : [self stringWithString:testItem.name andCounter:20 *i]  };
        
        [result addObject:testItem];
    }
    
    return result;
}

- (NSMutableArray *)dummyGroupMemberNamesForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    for (int i = 0; i < 30; i++) {
        GroupMemberName *testItem = [[GroupMemberName alloc] init];
        testItem.name = [self stringWithString:@"memberName" andCounter:20 *i];
        
        testItem.server = server;
        testItem.itemKeys = @{ @"Name" : [self stringWithString:testItem.name andCounter:20 *i]  };
        
        [result addObject:testItem];
    }
    
    return result;
}

- (NSMutableArray *)dummyDomainsForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    for (int i = 0; i < 30; i++) {
        Domain *testItem = [[Domain alloc] init];
        testItem.name = [self stringWithString:@"domainName" andCounter:20 *i];
        
        testItem.domainName = [self stringWithString:@"STANDARD" andCounter:20 *i];
        testItem.domainDescription = [self dummyDescription];
        
        testItem.lastUpdate = [[NSDate alloc]init];
        testItem.lastUpdateBy = [self stringWithString:@"LastUpdateBy" andCounter:20 *i];
        testItem.server = server;
        testItem.itemKeys = @{ @"Name" : [self stringWithString:testItem.name andCounter:20 *i]  };
        
        [result addObject:testItem];
    }
    
    return result;
}

- (NSMutableArray *)dummyPolicySetsForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    for (int i = 0; i < 30; i++) {
        PolicySet *testItem = [[PolicySet alloc] init];
        testItem.name = [self stringWithString:@"policyName" andCounter:20 *i];
        
        testItem.setName = [self stringWithString:@"setName" andCounter:20 *i];
        testItem.domainName = @"STANDARD_0";

        if (i == 0) {
           testItem.setName = @"ACTIVE";
        }

        testItem.policySetDescription = [self dummyDescription];
        testItem.defaultManagementClass = [self stringWithString:@"A_defaultManagementClass" andCounter:20 *i];
        
        testItem.lastUpdate = [[NSDate alloc]init];
        testItem.lastUpdateBy = [self stringWithString:@"LastUpdateBy" andCounter:20 *i];
        testItem.server = server;
        testItem.itemKeys = @{ @"Name" : [self stringWithString:testItem.name andCounter:20 *i]  };
        
        [result addObject:testItem];
    }
    
    return result;
}

- (NSMutableArray *)dummyManagementClassesForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    BuCopyGroup *buGroup = [[BuCopyGroup alloc] init];
    buGroup.cpyGroupName = @"BUGroup";
    buGroup.cpyMode = @"Mode";
    buGroup.destination = @"destination";
    buGroup.frequency = @"frequency";
    buGroup.lastUpdate = [[NSDate alloc]init];
    buGroup.lastUpdateBy = @"LastUpdateBy";
    buGroup.profile = @"profile";
    buGroup.retainExtraVersions = @"retainExtraVersions";
    buGroup.retainOnlyVersions = @"retainOnlyVersions";
    buGroup.serialization = @"serialization";
    buGroup.tocDestination = @"tocDestination";
    buGroup.versionsDataDeleted = @"versionsDataDeleted";
    buGroup.versionsDataExist = @"versionsDataExist";
    
    
    ArCopyGroup *arGroup = [[ArCopyGroup alloc]init];
    arGroup.cpyGroupName = @"ARGroup";
    arGroup.destination = @"destination";
    arGroup.lastUpdate = [[NSDate alloc]init];
    arGroup.lastUpdateBy = @"LastUpdateBy";
    arGroup.profile = @"profile";
    arGroup.serialization = @"serialization";
    arGroup.retainMinimumDays = 5;
    arGroup.retainVersion = @"retainVersion";
    arGroup.retentionInitiation = @"retentionInitiation";
    
    for (int i = 0; i < 30; i++) {
        ManagementClass *testItem = [[ManagementClass alloc] init];
        testItem.name = [self stringWithString:@"managementClassName" andCounter:20 *i];
        
        testItem.className = [self stringWithString:@"className" andCounter:20 *i];
        testItem.domainName = [self stringWithString:@"className" andCounter:20 *i];
        testItem.setName = [self stringWithString:@"setName" andCounter:20 *i];
        
        if (i < 20) {
            testItem.domainName = @"STANDARD_0";
            testItem.setName = @"ACTIVE";
        }
        
        testItem.managementClassDescription  = [self dummyDescription];
        testItem.defaultManagementClass =  ((i == 3) ? @"Yes" : @"No");
        
        testItem.lastUpdate = [[NSDate alloc]init];
        testItem.lastUpdateBy = [self stringWithString:@"LastUpdateBy" andCounter:20 *i];
        testItem.server = server;
        testItem.itemKeys = @{ @"Name" : [self stringWithString:testItem.name andCounter:20 *i]  };
        
        testItem.migrationDestination = @"Test_P_S_NATive";

        NSMutableArray *cpyGroups = [[NSMutableArray alloc]init];
        
        buGroup.className = testItem.className;
        buGroup.domainName = testItem.domainName;
        buGroup.setName = testItem.setName;

        [cpyGroups addObject:buGroup];
        
        arGroup.className = testItem.className;
        arGroup.domainName = testItem.domainName;
        arGroup.setName = testItem.setName;

        [cpyGroups addObject:arGroup];
        
        if (i % 2 == 0) {
            [cpyGroups removeObject:arGroup];
        }
        
        if (i % 3 == 0) {
            [cpyGroups removeObject:buGroup];
        }
        
        testItem.cpyGroups = cpyGroups;

        [result addObject:testItem];
    }
    
    return result;
}


- (NSMutableArray *)dummyClientSchedulesForServer:(TsmServer *)server{
    NSMutableArray *result = [[NSMutableArray alloc]init];
    
    for (int i = 0; i < 30; i++) {
        ClientSchedule *testItem = [[ClientSchedule alloc] init];
        testItem.action = @"Archive";
        testItem.objects = [self stringWithString:@"Objects" andCounter:20 *i];
        testItem.options = [self stringWithString:@"Options" andCounter:20 *i];
        testItem.dayOfMonth = @"Friday";
        testItem.dayOfWeek = @"Firday";
        testItem.duration = i;
        testItem.durationUnits = [self stringWithString:@"DurationUnits" andCounter:20 *i];
        testItem.expiration = [[NSDate alloc] init];
        testItem.lastUpdate = [[NSDate alloc] init];
        testItem.lastUpdateBy = [self stringWithString:@"LastUpdateBy" andCounter:20 *i];
        testItem.month = @"April";
        testItem.period = i;
        testItem.periodUnits = [self stringWithString:@"PeriodUnits" andCounter:20 *i];
        testItem.priority = i;
        testItem.profile = [self stringWithString:@"Profil" andCounter:20 *i];
        testItem.scheduleDescription =  [self dummyStringWithLength:100];
        testItem.scheduleName = [self stringWithString:@"ScheduleName" andCounter:20 *i];
        testItem.scheduleStyle = [self stringWithString:@"ScheduleStyle" andCounter:20 *i];
        testItem.startDate = [[NSDate alloc] init];
        testItem.startTime = [[NSDate alloc] init];
        testItem.weekOfMonth = @"First";
        
        
        testItem.domainName = [self stringWithString:@"className" andCounter:20 *i];
        
        if (i % 2 == 0) {
            testItem.action = @"Backup";
        }
        
        if (i < 20) {
            testItem.domainName = @"STANDARD_0";
        }
        
        testItem.server = server;
        testItem.name = testItem.title;
        testItem.itemKeys = @{ @"Name" : [self stringWithString:testItem.name andCounter:20 *i]  };
        
        [result addObject:testItem];
    }
    
    return result;
}


@end