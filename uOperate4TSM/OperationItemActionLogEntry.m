//
//  OperationItemActionLog.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionLogEntry.h"

@implementation OperationItemActionLogEntry

@synthesize operationItemName = _operationItemName;
@synthesize operationItemActionName = _operationItemActionName;
@synthesize actionStartDate = _actionStartDate;
@synthesize actionEndDate = _actionEndDate;
@synthesize actionStatus = _actionStatus;
@synthesize returnCode = _returnCode;
@synthesize requestText = _requestText;
@synthesize processId = _processId;
@synthesize requestId = _requestId;

@end
