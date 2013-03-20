//
//  SettingsManager.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 30.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "SettingsManager.h"
#import "SettingsStoreUserDefaults.h"

#define kBaseServerUrl @"baseServerUrl"
#define kUseDemoData @"useDemoData"
#define kMaxRecords @"maxRecords"
#define kTimezone @"timezone"

@implementation SettingsManager

+ (SettingsManager *)sharedManager {
    static SettingsManager *settingsManager = nil;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        settingsManager = [[super allocWithZone:NULL] init];
    });
    return settingsManager;
}

// Apple suggestion for singleton
+ (id)allocWithZone:(NSZone *)zone {
    return [self sharedManager];
}

// we don't want to generate multiple copies of the singleton.
- (id)copyWithZone:(NSZone *)zone {
    return self;
}

- (void)setBaseServerUrl:(NSString *)baseServerUrl {
    [[SettingsStoreUserDefaults sharedStore] setObject:baseServerUrl forKey:kBaseServerUrl];
    [[SettingsStoreUserDefaults sharedStore] synchronize];
}

- (NSString *)baseServerUrl {
    // dev @"http://vm-w8/api/"
    // stg @"http://web-01.intern.urwtec.de/api/"
    NSString *baseUrl = [[SettingsStoreUserDefaults sharedStore] objectForKey:kBaseServerUrl];
   return baseUrl;
}

- (void)timeZoneForRestkitMapping:(NSString *)timeZone {
    [[SettingsStoreUserDefaults sharedStore] setObject:timeZone forKey:kTimezone];
    [[SettingsStoreUserDefaults sharedStore] synchronize];
}

- (NSString *)timeZoneForRestkitMapping {
    // German: @"UTC+01:00"
    NSString *result = [[SettingsStoreUserDefaults sharedStore] objectForKey:kTimezone];
    if (!result) {
        return @"UTC+01:00";
    }
    return result;
}

- (void)setUseDemoData:(BOOL)useDemoData {
    [[SettingsStoreUserDefaults sharedStore] setBool:useDemoData forKey:kUseDemoData];
    [[SettingsStoreUserDefaults sharedStore] synchronize];
}

- (BOOL)useDemoData {
    if (!self.baseServerUrl) {
        [self setUseDemoData:YES];
        return YES;
    }
   return [[SettingsStoreUserDefaults sharedStore] boolForKey:kUseDemoData];
}

- (void)setMaxRecordsPerPage:(NSUInteger)maxRecords {
    [[SettingsStoreUserDefaults sharedStore] setInteger:maxRecords forKey:kMaxRecords];
    [[SettingsStoreUserDefaults sharedStore] synchronize];
}

- (NSUInteger)maxRecordsPerPage {
    NSUInteger maxRecords = [[SettingsStoreUserDefaults sharedStore] integerForKey:kMaxRecords];
    if (maxRecords == 0) {
        maxRecords = 100;
    }
    return maxRecords;
}

@end
