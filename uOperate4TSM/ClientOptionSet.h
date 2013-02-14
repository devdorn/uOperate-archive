//
//  ClientOptionSet.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "BaseOperationItem.h"

@interface ClientOptionSet : BaseOperationItem

@property (nonatomic, copy) NSString *force;
@property (nonatomic, copy) NSString *obsolete;
@property (nonatomic, copy) NSString *optionName;
@property (nonatomic, copy) NSString *optionSetName;
@property (nonatomic, copy) NSString *optionValue;
@property (nonatomic) NSInteger sequenceNumber;
@property (nonatomic, copy) NSString *whenObsolete;

@end