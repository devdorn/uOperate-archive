//
//  SettingsStoreUserDefaults.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "SettingsStoreUserDefaults.h"

@implementation SettingsStoreUserDefaults

+ (SettingsStoreUserDefaults *)sharedStore {
    static SettingsStoreUserDefaults *settingsStoreUserDefaults = nil;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        settingsStoreUserDefaults = [[super allocWithZone:NULL] init];
    });
    return settingsStoreUserDefaults;
}

// Apple suggestion for singleton
+ (id)allocWithZone:(NSZone *)zone {
    return [self sharedStore];
}

// we don't want to generate multiple copies of the singleton.
- (id)copyWithZone:(NSZone *)zone {
    return self;
}

- (void)setBool:(BOOL)value forKey:(NSString*)key {
    [[NSUserDefaults standardUserDefaults] setBool:value forKey:key];
}

- (void)setFloat:(float)value forKey:(NSString*)key {
    [[NSUserDefaults standardUserDefaults] setFloat:value forKey:key];
}

- (void)setDouble:(double)value forKey:(NSString*)key {
    [[NSUserDefaults standardUserDefaults] setDouble:value forKey:key];
}

- (void)setInteger:(int)value forKey:(NSString*)key {
    [[NSUserDefaults standardUserDefaults] setInteger:value forKey:key];
}

- (void)setObject:(id)value forKey:(NSString*)key {
    [[NSUserDefaults standardUserDefaults] setObject:value forKey:key];
}

- (BOOL)boolForKey:(NSString*)key {
    return [[NSUserDefaults standardUserDefaults] boolForKey:key];
}

- (float)floatForKey:(NSString*)key {
    return [[NSUserDefaults standardUserDefaults] floatForKey:key];
}

- (double)doubleForKey:(NSString*)key {
    return [[NSUserDefaults standardUserDefaults] doubleForKey:key];
}

- (int)integerForKey:(NSString*)key {
    return [[NSUserDefaults standardUserDefaults] integerForKey:key];
}

- (id)objectForKey:(NSString*)key {
    return [[NSUserDefaults standardUserDefaults] objectForKey:key];
}

- (BOOL)synchronize {
    return [[NSUserDefaults standardUserDefaults] synchronize];
}

@end
