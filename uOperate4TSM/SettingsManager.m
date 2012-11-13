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

@end
