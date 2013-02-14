//
//  ArCopyGroup.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@interface ArCopyGroup : BaseOperationItem

@property (nonatomic, copy) NSString *className;

// we had to change the property name because of
// compiler error: error: property's synthesized gette follows Cocoa naming convention for returning 'owned' objects
// ArCopyGroup.h:15:39: note: property declared here @property (nonatomic, copy) NSString *copyGroupName;
@property (nonatomic, copy) NSString *cpyGroupName;

@property (nonatomic, copy) NSString *destination;
@property (nonatomic, copy) NSString *domainName;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, copy) NSString *profile;
@property (nonatomic) NSInteger retainMinimumDays;
@property (nonatomic, copy) NSString *retainVersion;
@property (nonatomic, copy) NSString *retentionInitiation;
@property (nonatomic, copy) NSString *serialization;
@property (nonatomic, copy) NSString *setName;

@end
