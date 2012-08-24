//
//  Session.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "User.h"

@interface Session : NSObject

@property (nonatomic, strong) id sessionToken;
@property (nonatomic, strong) User *currentUser;

+ (Session *)sharedSession;

@end
