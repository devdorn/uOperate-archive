//
//  TestHelper.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "TestHelper.h"
#import "KeyLabelValue.h"

@implementation TestHelper

+ (NSDictionary *)accessibilityValuesForAccessibilityObjectString:(NSString *)objectString {
    NSMutableDictionary *result = [[NSMutableDictionary alloc] init];
    NSArray *listItems = [objectString componentsSeparatedByString:@";"];
    for (NSString *item in listItems) {
        NSArray *components = [item componentsSeparatedByString:@"="];
        [result setObject:[components objectAtIndex:1] forKey:[components objectAtIndex:0]];
    }
    
    return result;
}

+ (NSDictionary *)accessabilityElementValuesForLabel:(NSString *)label {
    UIAccessibilityElement *item = [[UIApplication sharedApplication] accessibilityElementWithLabel:label];
    NSString *itemValue = item.accessibilityValue;
    return [TestHelper accessibilityValuesForAccessibilityObjectString:itemValue];
}

+ (NSString *)accessabilityElementValueForLabel:(NSString *)label {
    UIAccessibilityElement *item = [[UIApplication sharedApplication] accessibilityElementWithLabel:label];
    return item.accessibilityValue;
}

+ (BOOL)hasAccessabilityElementWithLabel:(NSString *)label {
    return ([[UIApplication sharedApplication] accessibilityElementWithLabel:label] != nil);
}

+ (NSString *)labelForIndex:(NSInteger)index ofLabelArray:(NSArray *)labels {
    KeyLabelValue *result = [labels objectAtIndex:index];
    return [result.label stringByAppendingPathExtension:@": "];
}

+ (NSString *)labelForText:(NSString *)text {
    return [text stringByAppendingPathExtension:@": "];
}

@end
