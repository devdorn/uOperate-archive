//
//  ConnectedComputer.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@interface ConnectedComputer : BaseOperationItem

@property (nonatomic, copy) NSString *archiveDeleteAllowed;
@property (nonatomic, strong) NSDecimalNumber *bytesReceivedLastSession;
@property (nonatomic, strong) NSDecimalNumber *bytesSendLastSession;
@property (nonatomic, copy) NSString *communicationMethodLastSession;
@property (nonatomic) float communicationWaitLastSession;
@property (nonatomic, copy) NSString *compression;
@property (nonatomic) float durationOfLastSession;
@property (nonatomic, copy) NSString *hLAddress;
@property (nonatomic) float idleWaitLastSession;
@property (nonatomic) NSInteger invalidSignOnCount;
@property (nonatomic, strong) NSDate *lastAccessDate;
@property (nonatomic, copy) NSString *lLAddress;
@property (nonatomic, copy) NSString *locked;
@property (nonatomic) float mediaWaitLastSession;
@property (nonatomic, copy) NSString *nodeName;
@property (nonatomic, strong) NSDate *passwordSetDate;
@property (nonatomic, copy) NSString *registeringAdmin;
@property (nonatomic, strong) NSDate *registrationDate;
@property (nonatomic, copy) NSString *url;

@end
