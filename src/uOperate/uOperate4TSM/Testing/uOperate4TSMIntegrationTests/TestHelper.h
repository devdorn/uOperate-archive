//
//  TestHelper.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "UIApplication-KIFAdditions.h"

@interface TestHelper : NSObject

+ (NSDictionary *)accessibilityValuesForAccessibilityObjectString:(NSString *)objectString;
+ (NSDictionary *)accessabilityElementValuesForLabel:(NSString *)label;
+ (NSString *)accessabilityElementValueForLabel:(NSString *)label;
+ (BOOL)hasAccessabilityElementWithLabel:(NSString *)label;
+ (NSString *)labelForIndex:(NSInteger)index ofLabelArray:(NSArray *)labels;
+ (NSString *)labelForText:(NSString *)text;

@end
