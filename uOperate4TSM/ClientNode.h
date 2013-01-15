//
//  ClientNode.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "ConnectedComputer.h"

@interface ClientNode : ConnectedComputer

@property (nonatomic) YesNoType aggregation;
@property (nonatomic) FilespaceRenameType autoFilespaceRename;
@property (nonatomic) YesNoType backupDeleteAllowed;
@property (nonatomic) NSUInteger clientLevel;
@property (nonatomic, copy) NSString *clientOSLevel;
@property (nonatomic) NSUInteger clientRelease;
@property (nonatomic) NSUInteger clientSubLevel;
@property (nonatomic) NSUInteger clientVersion;
@property (nonatomic, copy) NSString *collocationGroupName;
@property (nonatomic, copy) NSString *contact;
@property (nonatomic, copy) NSString *dataReadPath;
@property (nonatomic, copy) NSString *dataWritePath;
@property (nonatomic, copy) NSString *domainName;
@property (nonatomic, copy) NSString *emailAddress;
@property (nonatomic, copy) NSString *guid;
@property (nonatomic) float idleWaitLastSession;
@property (nonatomic) YesNoType keepMountPoint;
@property (nonatomic) NSInteger maximumMountPointsAllowed;
@property (nonatomic, copy) NSString *nodeType;
@property (nonatomic, copy) NSString *optionSet;
@property (nonatomic) NSInteger passwordExpirationPeriod;
@property (nonatomic, copy) NSString *platformName;
@property (nonatomic, copy) NSString *proxyNodeAgent;
@property (nonatomic, copy) NSString *proxyNodeTarget;
@property (nonatomic, copy) NSString *sessionInitiation;
@property (nonatomic, copy) NSString *tcpAddress;
@property (nonatomic, copy) NSString *tcpName;
@property (nonatomic) NSInteger transactionGroupMax;
@property (nonatomic, copy) NSString *validateProtocol;

@end

