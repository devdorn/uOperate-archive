//
//  OperationItemActionParameterValue.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class OperationItemActionParameter;
@class SoftwareVersionRange;

@interface OperationItemActionParameterValue : NSObject<NSCopying, NSCoding>

@property (nonatomic, weak) OperationItemActionParameter *operationItemActionParameter;
// to indicate custom controls?
@property (nonatomic, copy) NSString *type;
@property (nonatomic, strong) id content;
@property (nonatomic, strong) SoftwareVersionRange *availableVersionRange;
@property (nonatomic, getter = isRequired) BOOL required;
@property (nonatomic, getter = isDefaultValue) BOOL defaultValue;
@property (nonatomic, getter = isHidden) BOOL hidden;
@property (nonatomic, copy) NSString *customCellName;

- (id)initWithType:(NSString *)type content:(id)content andOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;

@end
