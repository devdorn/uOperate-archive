//
//  Domain.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "BaseOperationItem.h"

@interface Domain : BaseOperationItem

@property (nonatomic, strong) NSDate *activateDate;
@property (nonatomic, copy) NSString *activatedPolicySet;
@property (nonatomic, copy) NSString *activeStgPools;
@property (nonatomic) NSInteger archiveRetention;
@property (nonatomic) NSInteger backupRetention;
@property (nonatomic, copy) NSString *defaultMgmtClass;
@property (nonatomic, copy) NSString *domainDescription;
@property (nonatomic, copy) NSString *domainName;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic) NSInteger numNodes;
@property (nonatomic, copy) NSString *profile;

@end
