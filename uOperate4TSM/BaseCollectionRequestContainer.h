//
//  BaseCollectionRequestContainer.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.11.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "RequestResultStatus.h"

@interface BaseCollectionRequestContainer : NSObject

@property (nonatomic, strong) NSMutableArray *collection;
//@property (nonatomic, strong) RequestResultStatus *status;

@end
