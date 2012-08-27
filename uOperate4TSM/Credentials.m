//
//  Credentials.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 27.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Credentials.h"

@implementation Credentials

- (id)initWithHost:(NSString *)host username:(NSString *)username password:(NSString *)password andSecurtyToken:(NSString *)securtyToken {
    self = [super init];
    if (self) {
        self.host = host;
        self.username = username;
        self.password = password;
        self.securtyToken = securtyToken;
    }
    return self;
}
@end
