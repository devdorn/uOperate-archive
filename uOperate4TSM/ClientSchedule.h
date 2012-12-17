//
//  ClientSchedule.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseTsmSchedule.h"

@interface ClientSchedule : BaseTsmSchedule

@property (nonatomic, copy) NSString *actions;
@property (nonatomic, copy) NSString *domainName;
@property (nonatomic, copy) NSString *objects;
@property (nonatomic, copy) NSString *options;

@end
