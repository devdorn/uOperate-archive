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

- (void)commonInit {
    // dummy
    self.currentUser = [[User alloc] init];
    self.currentUser.username = @"urwer.h";
}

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

@end
