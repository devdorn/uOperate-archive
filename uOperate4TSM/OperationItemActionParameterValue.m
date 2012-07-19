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
@synthesize customCellName = _customCellName;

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

//- (void)setContent:(id)content {
//    if (!content) {
//        XLog(@"NIL VALUE!!");
//    }
//    
//    _content = content;
//}

#pragma mark - NSCopying 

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
        [copy setCustomCellName:self.customCellName];
        
        // TBD: we don't want a copy of the pointer?
        // we can't make a deep copy because we have an infinite loop
        // pointer must be set from the parent (OperationItemActionParameter in this case)
        // [copy setOperationItemActionParameter:self.operationItemActionParameter];
        
//        XLog(@"copy : %@", [copy content]);
   }
    return copy;
}

#pragma mark - NSCoding

- (void)encodeWithCoder:(NSCoder *)encoder {
    [encoder encodeObject:self.type forKey:@"type"];
    [encoder encodeObject:self.content forKey:@"content"];       
    [encoder encodeObject:self.availableVersionRange forKey:@"availableVersionRange"];    
    [encoder encodeBool:self.required forKey:@"required"];    
    [encoder encodeBool:self.defaultValue forKey:@"defaultValue"];    
    [encoder encodeBool:self.hidden forKey:@"hidden"];        
    [encoder encodeObject:self.customCellName forKey:@"customCellName"];       
}

- (id)initWithCoder:(NSCoder *)decoder {
    if((self = [super init])) {
        self.type = [decoder decodeObjectForKey:@"type"];
        self.content = [decoder decodeObjectForKey:@"content"];        
        self.availableVersionRange = [decoder decodeObjectForKey:@"availableVersionRange"];       
        self.required = [decoder decodeBoolForKey:@"required"];       
        self.defaultValue = [decoder decodeBoolForKey:@"defaultValue"];       
        self.hidden = [decoder decodeBoolForKey:@"hidden"];               
        self.customCellName = [decoder decodeObjectForKey:@"customCellName"];               
    }
    return self;
}

#pragma mark -

- (BOOL)isEqual:(id)object {
    if (![object isKindOfClass:[OperationItemActionParameterValue class]]) {
        return NO;
    }
    OperationItemActionParameterValue *val = object;
    
    BOOL result = [self.type isEqualToString:val.type];
    result &= [self.content isEqual:val.content];
    
    return result;
}

- (NSString *)description {
    return [NSString stringWithFormat:
            @"\ntype = %@\ncontent = %@\n \
            availableVersionRange = %@\nisRequired = %d\n \
            isDefaultValue = %d\n \
            isHidden = %d\ncustomCellName = %@\n",
            self.type, self.content, 
            self.availableVersionRange, 
            self.isRequired, self.isDefaultValue,
            self.isHidden, self.customCellName];
}

@end
