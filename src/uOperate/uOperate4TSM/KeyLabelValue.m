//
//  LabelValue.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 30.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "KeyLabelValue.h"

@implementation KeyLabelValue
@synthesize key = _key, label = _label, value = _value;

- (id)initWithLabel:(NSString *)label andValue:(id)value {
    self = [super init];
    if (self) {
        // we need to prefix this so we don't get confused in the .strings file
        [self setLabel:[Common localizedString:label withLocalisationPrefix:@"KeyLabelValue"]];
        // we had to provide at least some space value to get the labelValue control to work
        if (!value) {
            value = @"  ";
        }
        [self setValue:value];
    }
    return self;
}

- (id)initWithKey:(NSString *)key andValue:(id)value {
    return [self initWithKey:key label:key andValue:value];
}

- (id)initWithKey:(NSString *)key andLabel:(id)label {
    return [self initWithKey:key label:label andValue:label];
}

- (id)initWithKey:(NSString *)key label:(NSString *)label andValue:(id)value {
    self = [self initWithLabel:label andValue:value];
    if (self) {
        [self setKey:key];
    }
    return self;
}

@end
