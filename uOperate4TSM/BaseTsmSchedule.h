//
//  BaseTsmSchedule.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "BaseOperationItem.h"

@interface BaseTsmSchedule : BaseOperationItem

@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, copy) NSString *dayOfMonth;
@property (nonatomic, copy) NSString *dayOfWeek;
@property (nonatomic, copy) NSString *scheduleDescription;
@property (nonatomic) NSInteger duration;
@property (nonatomic, copy) NSString *durationUnits;
@property (nonatomic, strong) NSDate *expiration;
@property (nonatomic, copy) NSString *month;
@property (nonatomic) NSInteger period;
@property (nonatomic, copy) NSString *periodUnits;
@property (nonatomic) NSInteger priority;
@property (nonatomic, copy) NSString *profile;
@property (nonatomic, copy) NSString *scheduleName;
@property (nonatomic, copy) NSString *scheduleStyle;
@property (nonatomic, strong) NSDate *startDate;
@property (nonatomic, strong) NSDate *startTime;
@property (nonatomic, copy) NSString *weekOfMonth;

@end
