//
//  ServerOption.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationItem.h"

@interface ServerOption : BaseOperationItem

@property (nonatomic, copy) NSString *optionName;
@property (nonatomic, copy) NSString *optionValue;

@end
