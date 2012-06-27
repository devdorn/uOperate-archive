//
//  OperationItemActionParameter.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class OperationItemActionParameterValue;

#define kStaticParameterList @"StaticParameterList"
#define kDynamicParameterList @"DynamicParameterList"
#define kNumericParameter @"NumericParameter"

@interface OperationItemActionParameter : NSObject

// to indicate custom controls?
@property (nonatomic) NSString *type;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, strong) NSMutableArray *parameterValues;
// should be alway first position (0) if negativ, default value "not set"
@property (nonatomic) NSInteger defaultValueIndex;
@property (nonatomic, getter = isRequired) BOOL required;
@property (nonatomic, strong) NSMutableArray *possibleValues;
@property (nonatomic) SoftwareVersionRange availableVersionRange;

- (void)setParameterValue:(OperationItemActionParameterValue *)selectedItem; 
- (OperationItemActionParameterValue *)parameterValue;


- (id)initWithType:(NSString *)type andVersionRange:(SoftwareVersionRange)versionRange;
- (OperationItemActionParameterValue *)operationItemActionParameterValueAtIndex:(NSUInteger)index;
- (OperationItemActionParameterValue *)operationItemActionParameterDefaultValue;



@end
