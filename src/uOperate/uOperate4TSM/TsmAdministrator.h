//
//  TsmAdministrator.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@interface TsmAdministrator : BaseOperationItem

@property (nonatomic, copy) NSString *administratorName;
@property (nonatomic, copy) NSString *analystPrivilege;
@property (nonatomic, copy) NSString *clientAccessPrivilege;
@property (nonatomic, copy) NSString *clientOwnerPrivilege;
@property (nonatomic, copy) NSString *contact;
@property (nonatomic, copy) NSString *emailAddress;
@property (nonatomic) NSInteger invalidSignOnCount;
@property (nonatomic, strong) NSDate *lastAccessDate;
@property (nonatomic, copy) NSString *locked;
@property (nonatomic, copy) NSString *operatorPrivilege;
@property (nonatomic) NSInteger passwordExpirationPeriod;
@property (nonatomic, strong) NSDate *passwordSetDate;
@property (nonatomic, copy) NSString *policyPrivilege;
@property (nonatomic, copy) NSString *profile;
@property (nonatomic, copy) NSString *registeringAdmin;
@property (nonatomic, strong) NSDate *registrationDate;
@property (nonatomic, copy) NSString *storagePrivilege;
@property (nonatomic, copy) NSString *systemPrivilege;

@end
