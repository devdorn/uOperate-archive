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

@property (nonatomic, copy) NSString *aggregation;
@property (nonatomic, copy) NSString *autoFilespaceRename;
@property (nonatomic, copy) NSString *backupDeleteAllowed;
@property (nonatomic) NSInteger clientLevel;
@property (nonatomic, copy) NSString *clientOSLevel;
@property (nonatomic) NSInteger clientRelease;
@property (nonatomic) NSInteger clientSubLevel;
@property (nonatomic) NSInteger clientVersion;
@property (nonatomic, copy) NSString *collocationGroupName;
@property (nonatomic, copy) NSString *contact;
@property (nonatomic, copy) NSString *dataReadPath;
@property (nonatomic, copy) NSString *dataWritePath;
@property (nonatomic, copy) NSString *domainName;
@property (nonatomic, copy) NSString *emailAddress;
@property (nonatomic, copy) NSString *guid;
@property (nonatomic) float idleWaitLastSession;
@property (nonatomic, copy) NSString *keepMountPoint;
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
@property (nonatomic, copy) NSString *communicationMethodLastSession;
@property (nonatomic) NSInteger invalidSignOnCount;
@property (nonatomic, strong) NSDate *passwordSetDate;


@end

