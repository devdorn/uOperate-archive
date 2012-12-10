//
//  TsmProcess.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItem.h"

@interface TsmProcess : OperationItem

@property (nonatomic) NSDecimal bytesProcessed;
@property (nonatomic, copy) NSString *description;
@property (nonatomic) NSInteger filesProcessed;
@property (nonatomic) NSInteger processNumber;
@property (nonatomic, strong) NSDate *startDate;
@property (nonatomic, copy) NSString *status;

@end
