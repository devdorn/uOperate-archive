//
//  URWOperationalStore.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <RestKit/RestKit.h>

@class Server;
@class Library;

@interface OperationsStore : NSObject <RKRequestDelegate>{
    int _retryCounter;
}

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

- (void)loadServersWithBlock:(void (^)(id data, NSError * error))block;

@end