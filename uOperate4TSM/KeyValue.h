//
//  KeyValue.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 30.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface KeyValue : NSObject

@property (nonatomic, strong) id key;
@property (nonatomic, strong) id value;

- (id)initWithKey:(id)key andValue:(id)value;
- (id)initWithLocalizedKey:(id)key andValue:(id)value;

@end
