//
//  AdminSchedule.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "BaseTsmSchedule.h"

@interface AdminSchedule : BaseTsmSchedule

@property (nonatomic, copy) NSString *command;
@property (nonatomic, copy) NSString *adminScheduleDescription;
@property (nonatomic, getter = isActive) BOOL active;

@end