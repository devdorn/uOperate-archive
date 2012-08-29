//
//  User.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUOperateModel.h"

@interface User : NSObject<BaseUOperateModel>

@property (nonatomic, copy) NSString *username;
@property (nonatomic, copy) NSString *title;

//+ (User *)currentUser;

@end
