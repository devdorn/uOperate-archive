//
//  CopyGroup.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 03.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

/* Container for both (Backup and Archive) CopyGroups */
@interface CopyGroup : NSObject

@property (nonatomic, copy) NSString *className;
@property (nonatomic, copy) NSString *cpyGroupName;
@property (nonatomic, copy) NSString *cpyMode;
@property (nonatomic, copy) NSString *destination;
@property (nonatomic, copy) NSString *domainName;
@property (nonatomic) NSInteger frequency;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, copy) NSString *profile;
@property (nonatomic, copy) NSString *retainExtraVersions;
@property (nonatomic) NSInteger retainMinimumDays;
@property (nonatomic, copy) NSString *retainOnlyVersions;
@property (nonatomic, copy) NSString *retainVersion;
@property (nonatomic, copy) NSString *retentionInitiation;
@property (nonatomic, copy) NSString *serialization;
@property (nonatomic, copy) NSString *setName;
@property (nonatomic, copy) NSString *tocDestination;
@property (nonatomic, copy) NSString *versionsDataDeleted;
@property (nonatomic, copy) NSString *versionsDataExist;

@property (nonatomic) OperationItemType cpyGroupType;

@end
