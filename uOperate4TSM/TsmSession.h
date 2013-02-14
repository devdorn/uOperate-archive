//
//  TsmSession.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@interface TsmSession : BaseOperationItem

@property (nonatomic, strong) NSDecimalNumber *bytesReceived;
@property (nonatomic, strong) NSDecimalNumber *bytesSent;
@property (nonatomic, copy) NSString *clientName;
@property (nonatomic, copy) NSString *clientPlatform;
@property (nonatomic, copy) NSString *communicationMethod;
@property (nonatomic, copy) NSString *inputMountWait;
@property (nonatomic, copy) NSString *inputVolAccess;
@property (nonatomic, copy) NSString *inputVolWait;
@property (nonatomic, copy) NSString *lastVerb;
@property (nonatomic, copy) NSString *mountPointWait;
@property (nonatomic, copy) NSString *outputMountWait;
@property (nonatomic, copy) NSString *outputVolAccess;
@property (nonatomic, copy) NSString *outputVolWait;
@property (nonatomic, copy) NSString *ownerName;
@property (nonatomic) NSInteger sessionId;
@property (nonatomic, copy) NSString *sessionState;
@property (nonatomic, copy) NSString *sessionType;
@property (nonatomic, strong) NSDate *startDate;
@property (nonatomic, copy) NSString *verbState;
@property (nonatomic) NSInteger waitTime;

@end