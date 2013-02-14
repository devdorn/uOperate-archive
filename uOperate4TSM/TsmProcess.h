//
//  TsmProcess.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@interface TsmProcess : BaseOperationItem

@property (nonatomic, strong) NSDecimalNumber *bytesProcessed;
@property (nonatomic, copy) NSString *tsmProcessDescription;
@property (nonatomic) NSInteger filesProcessed;
@property (nonatomic) NSInteger processNumber;
@property (nonatomic, strong) NSDate *startDate;
@property (nonatomic, copy) NSString *status;

@end
