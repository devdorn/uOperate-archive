//
//  Credentials.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 27.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface Credentials : NSObject

@property (nonatomic, copy) NSString *host;
@property (nonatomic, copy) NSString *username;
@property (nonatomic, copy) NSString *password;
@property (nonatomic, copy) NSString *securtyToken;

- (id)initWithHost:(NSString *)host username:(NSString *)username password:(NSString *)password andSecurtyToken:(NSString *)securtyToken;

@end
