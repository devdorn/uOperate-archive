//
//  BaseSettingsStore.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseSettingsStore.h"

#define ERROR_STRING @"'%@' must be implemented in subclasses of BaseSettingsStore."

@implementation BaseSettingsStore

- (void)setObject:(id)value forKey:(NSString*)key {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:ERROR_STRING, NSStringFromSelector(_cmd)]];
}

- (id)objectForKey:(NSString*)key {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:ERROR_STRING, NSStringFromSelector(_cmd)]];
    return nil;
}

- (void)setBool:(BOOL)value forKey:(NSString*)key {
    [self setObject:[NSNumber numberWithBool:value] forKey:key];
}

- (void)setFloat:(float)value forKey:(NSString*)key {
    [self setObject:[NSNumber numberWithFloat:value] forKey:key];
}

- (void)setInteger:(int)value forKey:(NSString*)key {
    [self setObject:[NSNumber numberWithInt:value] forKey:key];
}

- (void)setDouble:(double)value forKey:(NSString*)key {
    [self setObject:[NSNumber numberWithDouble:value] forKey:key];
}

- (BOOL)boolForKey:(NSString*)key {
    return [[self objectForKey:key] boolValue];
}

- (float)floatForKey:(NSString*)key {
    return [[self objectForKey:key] floatValue];
}
- (int)integerForKey:(NSString*)key {
    return [[self objectForKey:key] intValue];
}

- (double)doubleForKey:(NSString*)key {
    return [[self objectForKey:key] doubleValue];
}

- (BOOL)synchronize {
    return NO;
}

@end
