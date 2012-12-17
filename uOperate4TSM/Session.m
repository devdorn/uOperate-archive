//
//  Session.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Session.h"
#import "User.h"

@implementation Session

// TODO: init session:
// check keystore / usersettings for
// Server path / Api URL Username Password
// check sessionToken,.....

// Session should be started from LoginDialog, so we need some kind of callback

#pragma mark - Singelton
+ (Session *)sharedSession {
    static Session *sharedSession;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        sharedSession = [[super allocWithZone:NULL] init];
        [sharedSession commonInit];
    });
    return sharedSession;
}

// Apple suggestion for singleton
+ (id)allocWithZone:(NSZone *)zone {
    return [self sharedSession];
}

// we don't want to generate multiple copies of the singleton.
- (id)copyWithZone:(NSZone *)zone {
    return self;
}

- (void)commonInit {
    // dummy
    self.currentUser = [[User alloc] init];
    self.currentUser.username = @"urwer.h";
    self.accessToken = [Common convertToString:[NSDate date]];
}

- (NSString *)currentLanguageLocale {
    NSString * language = [[NSLocale preferredLanguages] objectAtIndex:0];
//    XLog(@"Language = %@", language);
    return language;
}

- (NSString *)appVersion {
    NSDictionary *infoDictionary = [[NSBundle mainBundle] infoDictionary];
    NSString *majorVersion = [infoDictionary objectForKey:@"CFBundleShortVersionString"];
//    NSString *minorVersion = [infoDictionary objectForKey:@"CFBundleVersion"];
//    XLog(@"Version = %@", majorVersion);
    return majorVersion;
}

- (NSString *)systemVersion {
    NSString *version = [[UIDevice currentDevice] systemVersion];
//    XLog(@"Version = %@", version);
    return version;
}

- (NSString *)clientIdentifier {
    return @"TBD!";
}

- (NSString *)userAgent{
    NSDictionary *infoDictionary = [[NSBundle mainBundle] infoDictionary];
    NSString *majorVersion = [infoDictionary objectForKey:@"CFBundleShortVersionString"];
    NSString *appName = [infoDictionary objectForKey:@"CFBundleDisplayName"];
    NSString * userAgent = [NSString stringWithFormat:@"%@/%@", appName, majorVersion];
//    XLog(@"User-Agent = %@", userAgent);
    return userAgent;
}

- (NSDictionary *)httpHeaders{
    NSDictionary *headers =
    [[NSDictionary alloc] initWithObjectsAndKeys:
     self.currentLanguageLocale, @"Accept-Language",
     self.userAgent, @"User-Agent",
     self.accessToken,@"X-uOperate-AccessToken",
     self.appVersion, @"X-uOperate-AppVersion",
     self.systemVersion, @"X-uOperate-SystemVersion",
     self.clientIdentifier, @"X-uOperate-ClientIdentifier",
     nil];
    return  headers;
}

@end
