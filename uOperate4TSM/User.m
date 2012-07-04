//
//  User.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "User.h"

@implementation User
@synthesize username = _username;
@synthesize title = _title;

+ (User *)currentUser {
    static User *user = nil;
    if (!user) {
        user = [[super allocWithZone:NULL] init];
        // DUMMY!
        user.username = @"urwer.h";
    }
    return user;
}

// Apple suggestion for singleton
+ (id)allocWithZone:(NSZone *)zone {
    return [self currentUser];
}

// we don't want to generate multiple copies of the singleton.
- (id)copyWithZone:(NSZone *)zone {
    return self;
}

@end
