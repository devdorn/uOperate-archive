//
//  OperationItemActionLog.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

typedef enum {
    OperationItemActionStatusCompletedError = 0,
    OperationItemActionStatusCompletedSuccessed = 1,
    OperationItemActionStatusRunning = 2,
    OperationItemActionStatusWaiting = 3
} OperationItemActionStatus;

@interface OperationItemActionLogEntry : NSObject

@property (nonatomic, copy) NSString *operationItemName;
@property (nonatomic, copy) NSString *operationItemActionName;
@property (nonatomic, strong) NSDate *actionStartDate;
@property (nonatomic, strong) NSDate *actionEndDate;
@property (nonatomic) OperationItemActionStatus actionStatus;
@property (nonatomic, copy) NSString *returnCode;
@property (nonatomic, copy) NSString *requestText;
@property (nonatomic, copy) NSString *processId;
@property (nonatomic, copy) NSString *requestId;

@end
