//
//  PolicySet.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"
#import "Domain.h"

@interface PolicySet : BaseOperationItem

@property (nonatomic, strong) Domain *domain;

@property (nonatomic, copy) NSString *defaultManagementClass;
@property (nonatomic, copy) NSString *policySetDescription;
@property (nonatomic, copy) NSString *domainName;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, copy) NSString *profile;
@property (nonatomic, copy) NSString *setName;

@property (nonatomic, readonly) BOOL isActive;

@end