//
//  TestHelper.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "TestHelper.h"

@implementation TestHelper

+ (NSDictionary *)accessibilityValuesForAccessibilityObjectString:(NSString *)objectString {
    NSMutableDictionary *result = [[NSMutableDictionary alloc] init];
    NSArray *listItems = [objectString componentsSeparatedByString:@","];
    if (!listItems.count && objectString) {
        [result setObject:objectString forKey:objectString];
    } else {
        for (NSString *item in listItems) {
            NSArray *components = [item componentsSeparatedByString:@"="];
            [result setObject:[components objectAtIndex:1] forKey:[components objectAtIndex:0]];
        }
    }
    
    return result;
}

+ (NSDictionary *)accessabilityElementValuesForLabel:(NSString *)label {
    UIAccessibilityElement *libraryItem = [[UIApplication sharedApplication] accessibilityElementWithLabel:label];
    NSString *itemValue = libraryItem.accessibilityValue;
    return [TestHelper accessibilityValuesForAccessibilityObjectString:itemValue];
}

+ (BOOL)hasAccessabilityElementWithLabel:(NSString *)label {
    return ([[UIApplication sharedApplication] accessibilityElementWithLabel:label] != nil);
}

@end
