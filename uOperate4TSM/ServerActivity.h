//
//  ServerActivity.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

typedef enum {
    ServerActivityTypeSession = 0,
    ServerActivityTypeProcess = 1,
    ServerActivityTypeRequest = 2
} ServerActivityType;

@interface ServerActivity : NSObject

@property (nonatomic, copy) NSString *activityId;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *startDate;
@property (nonatomic, copy) NSString *activityDescription;
@property (nonatomic) ServerActivityType serverActivityType;

@end
