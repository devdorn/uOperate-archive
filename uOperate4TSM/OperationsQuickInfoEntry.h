//
//  OperationItemActionLog.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

typedef enum {
    ProcessStatusCompletedError = 0,
    ProcessStatusRunning = 1,
    ProcessStatusWaiting = 2
} ProcessStatus;

typedef enum {
    ProcessHandlingTypeCancel = 0,
    ProcessHandlingTypeReply = 1
} ProcessHandlingType;

typedef enum {
    QuickInfoTypeSession = 0,
    QuickInfoTypeProcess = 1,
    QuickInfoTypeRequest = 2
} QuickInfoType;

@interface OperationsQuickInfoEntry : NSObject

@property (nonatomic, copy) NSString *processItemTitle;
@property (nonatomic, copy) NSString *processDescription;
@property (nonatomic, copy) NSString *processStatusText;
@property (nonatomic) ProcessStatus processStatus;
@property (nonatomic, copy) NSString *processId;
@property (nonatomic, copy) NSString *requestId;
@property (nonatomic) QuickInfoType quickInfoType;

@end
