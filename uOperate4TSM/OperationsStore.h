//
//  URWOperationalStore.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class Server;
@class Library;

@interface OperationsStore : NSObject

@property (nonatomic, strong) NSArray *localServer;

+ (OperationsStore *)sharedStore;
+ (Server *)serverWithName:(NSString *)serverName fromDataSource:(NSArray *)dataSource;

- (NSMutableArray *)fetchServerList;
- (NSMutableArray *)searchForServerWithServerName:(NSString *)serverName;

- (NSMutableArray *)fetchLibraryVolumesForLibrary:(Library *)library;
- (NSMutableArray *)filterLibraryVolumes:(NSArray *)libraryVolumes withStatus:(NSString *)status owner:(NSString *)owner andVolumeName:(NSString *)volumeName;

- (NSMutableArray *)fetchDrivesForServer:(Server *)server;
- (NSMutableArray *)fetchLibrariesForServer:(Server *)server;

@end