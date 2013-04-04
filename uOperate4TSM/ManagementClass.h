//
//  ManagementClass.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"
#import "PolicySet.h"
#import "BuCopyGroup.h"
#import "ArCopyGroup.h"

@interface ManagementClass : BaseOperationItem

@property (nonatomic, strong) PolicySet *policySet;

@property (nonatomic) NSInteger autoMigrateOnNonUse;
@property (nonatomic, copy) NSString *className;
@property (nonatomic, copy) NSString *defaultManagementClass;
@property (nonatomic, copy) NSString *managementClassDescription;
@property (nonatomic, copy) NSString *domainName;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, copy) NSString *migrationDestination;
@property (nonatomic, copy) NSString *migrationRequiresBackup;
@property (nonatomic, copy) NSString *profile;
@property (nonatomic, copy) NSString *setName;
@property (nonatomic, copy) NSString *spaceManagementTechnique;

@property (nonatomic, strong) NSArray *cpyGroups;

@property (nonatomic, readonly, strong) ArCopyGroup *arCopyGroup;
@property (nonatomic, readonly, strong) BuCopyGroup *buCopyGroup;

/* only used for edit CopyGroup Action (to make sure there is an instance)*/
@property (nonatomic, readonly, strong) ArCopyGroup *updateArCopyGroup;
@property (nonatomic, readonly, strong) BuCopyGroup *updateBuCopyGroup;

@end
