//
//  Association.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "BaseOperationItem.h"

@interface Association : BaseOperationItem

@property (nonatomic, copy) NSString *domainName;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, copy) NSString *nodeName;
@property (nonatomic, copy) NSString *scheduleName;

@end
