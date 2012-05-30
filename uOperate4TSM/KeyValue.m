//
//  KeyValue.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 30.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "KeyValue.h"

@implementation KeyValue
@synthesize key = _key, value = _value;

- (id)initWithKey:(id)key andValue:(id)value {
    self = [super init];
    if (self) {
        [self setKey:key];
        if (!value) {
            value = @"  ";
        }
        [self setValue:value];
    }
    return self;
}

- (id)initWithLocalizedKey:(id)key andValue:(id)value {
    NSString *localizedKey = NSLocalizedString(key, @"Localized Key");
    
    return [self initWithKey:localizedKey andValue:value];
}




@end
