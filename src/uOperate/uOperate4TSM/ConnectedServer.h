//
//  ConnectedServer.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "ConnectedComputer.h"

@interface ConnectedServer : ConnectedComputer

@property (nonatomic, copy) NSString *allowReplacement;
@property (nonatomic, copy) NSString *connectedServerDescription;
@property (nonatomic) NSInteger graceDeletionPeriod;
@property (nonatomic, copy) NSString *profile;
@property (nonatomic, copy) NSString *serverName;
@property (nonatomic, copy) NSString *serverPasswordSet;
@property (nonatomic, copy) NSString *validateProtocol;
@property (nonatomic) NSUInteger virtualVolumeInvalidSignOnCount;
@property (nonatomic, copy) NSString *virtualVolumePasswordSet;
@property (nonatomic, strong) NSDate *virtualVolumePasswordSetDate;

@end
