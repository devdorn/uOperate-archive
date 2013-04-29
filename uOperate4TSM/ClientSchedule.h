//
//  ClientSchedule.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseTsmSchedule.h"
#import "Domain.h"

@interface ClientSchedule : BaseTsmSchedule

@property (nonatomic, strong) Domain *domain;

@property (nonatomic, copy) NSString *action;
@property (nonatomic, copy) NSString *subAction;
@property (nonatomic, copy) NSString *domainName;
@property (nonatomic, copy) NSString *objects;
@property (nonatomic, copy) NSString *options;

@end
