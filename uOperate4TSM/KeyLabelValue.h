//
//  KeyValue.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 30.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface KeyLabelValue : NSObject

@property (nonatomic, copy) NSString *key;
@property (nonatomic, copy) NSString *label;
@property (nonatomic, strong) id value;

- (id)initWithKey:(NSString *)key andValue:(id)value;
- (id)initWithKey:(NSString *)key andLabel:(id)label;
- (id)initWithKey:(NSString *)key label:(NSString *)label andValue:(id)value;
- (id)initWithKey:(NSString *)key localizedLabel:(NSString *)label andValue:(id)value;

- (id)initWithLabel:(NSString *)label andValue:(id)value;
- (id)initWithLocalizedLabel:(NSString *)label andValue:(id)value;

@end
