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
#define kUseDummyData @"useDummyData"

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
    // stg @"http://uoperate-web-01.cloudapp.net/api/"
    NSString *baseUrl = [[SettingsStoreUserDefaults sharedStore] objectForKey:kBaseServerUrl];
//   XLog(@"BaseUrl : %@", baseUrl);
   return baseUrl;
}

- (void)setUseDummyData:(BOOL)useDummyData {
    [[SettingsStoreUserDefaults sharedStore] setBool:useDummyData forKey:kUseDummyData];
    [[SettingsStoreUserDefaults sharedStore] synchronize];
}

- (BOOL)useDummyData {
    if (!self.baseServerUrl) {
        [self setUseDummyData:YES];
        return YES;
    }
   return [[SettingsStoreUserDefaults sharedStore] boolForKey:kUseDummyData];
}

@end
