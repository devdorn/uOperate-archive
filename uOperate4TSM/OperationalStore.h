//
//  URWOperationalStore.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class Server;

@interface OperationalStore : NSObject

@property (nonatomic, strong) NSMutableArray *localServer;

+ (OperationalStore *)sharedStore;
+ (Server *)serverWithName:(NSString *)serverName fromDataSource:(NSArray *)dataSource;

- (NSMutableArray *)fetchServerList;
- (NSMutableArray *)fetchDrivesForServer:(Server *)server;
- (NSMutableArray *)fetchLibrariesForServer:(Server *)server;

@end
