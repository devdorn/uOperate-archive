//
//  OperationItemAction.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class OperationItem;

@interface OperationItemAction : NSObject

@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, strong) NSMutableArray *parameters;
@property (nonatomic, strong) NSMutableArray *operationItems;
@property (nonatomic) SoftwareVersionRange availableVersionRange;

- (id)initForVersionRange:(SoftwareVersionRange)versionRange;

- (NSString *)executionCommand;
- (BOOL)isParameterless;

@end
