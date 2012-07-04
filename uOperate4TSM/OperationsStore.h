//
//  URWOperationalStore.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class Server;

@interface OperationsStore : NSObject

@property (nonatomic, strong) NSMutableArray *localServer;

+ (OperationsStore *)sharedStore;
+ (Server *)serverWithName:(NSString *)serverName fromDataSource:(NSArray *)dataSource;

- (NSMutableArray *)fetchServerList;
- (NSArray *)searchForServerWithServerName:(NSString *)serverName;

- (NSMutableArray *)fetchDrivesForServer:(Server *)server;
- (NSMutableArray *)fetchLibrariesForServer:(Server *)server;

@end