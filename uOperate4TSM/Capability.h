//
//  Capabilities.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 27.11.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface Capability : NSObject

@property (nonatomic) int identifier;

- (id)initWithIdentifier:(int)identifier;

@end
