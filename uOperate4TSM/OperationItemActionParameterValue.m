//
//  OperationItemActionParameterValue.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameter.h"
#import "SoftwareVersionRange.h"

@implementation OperationItemActionParameterValue

@synthesize operationItemActionParameter = _operationItemActionParameter;

@synthesize type = _type;
@synthesize content = _content;
@synthesize availableVersionRange = _availableVersionRange;
@synthesize required = _required;
@synthesize defaultValue = _defaultValue;
@synthesize hidden = _hidden;


- (id)initWithType:(NSString *)type content:(id)content andOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super init];
    
    if (self) {
        _type = type;
        _content = content;
        _operationItemActionParameter = operationItemActionParameter;
        _required = NO;
        _defaultValue = NO;
    }
    return self;
}

-(id)init {
    return [self initWithType:@"" content:nil andOperationItemActionParameter:nil];
}


#pragma mark - NSCopying protocoll
- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    
    if (copy) {

        // Set primitives
        [copy setType:self.type];
        [copy setContent:self.content];
        [copy setAvailableVersionRange:self.availableVersionRange];
        [copy setRequired:self.required];
        [copy setDefaultValue:self.defaultValue];
        [copy setHidden:self.hidden];

        // we don't want a copy of the pointer
        [copy setOperationItemActionParameter:self.operationItemActionParameter];
        
//        XLog(@"copy : %@", [copy content]);
   }
    return copy;
}


#pragma mark -

- (BOOL)isEqual:(id)object {
    if (![object isKindOfClass:[OperationItemActionParameterValue class]]) {
        return NO;
    }
    OperationItemActionParameterValue *val = object;
    
    BOOL result = [self.type isEqualToString:val.type];
    result &= [self.content isEqual:val.content];
    result &= [self.availableVersionRange isEqual:self.availableVersionRange];
    result &= (self.required == self.required);
    
    return result;
}

@end
