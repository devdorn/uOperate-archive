//
//  Session.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "User.h"

@class TsmServer;

@interface Session : NSObject

@property (nonatomic, strong) id accessToken;
@property (nonatomic, strong) User *currentUser;
@property (nonatomic, strong) TsmServer *currentServer;
@property (nonatomic, readonly) NSString *currentLanguageLocale;
@property (nonatomic, readonly) NSString *appVersion;
@property (nonatomic, readonly) NSString *systemVersion;
@property (nonatomic, readonly) NSString *clientIdentifier;
@property (nonatomic, readonly) NSDictionary *httpHeaders;

+ (Session *)sharedSession;

@end
