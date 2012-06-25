//
//  Helper.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

typedef enum {
    SortDirectionAscending,
    SortDirectionDescending
} SortDirection;

typedef struct SoftwareVersionRange {
    NSUInteger minVersion;
    NSUInteger maxVersion;
} SoftwareVersionRange;

@interface Common : NSObject

+ (CGRect)frame:(CGRect)frame withNewX:(CGFloat)x;
+ (CGRect)frame:(CGRect)frame withNewY:(CGFloat)y;
+ (CGRect)frame:(CGRect)frame withNewX:(CGFloat)x andNewY:(CGFloat)y;
+ (CGRect)frame:(CGRect)frame expantToLeft:(CGFloat)newLeft;
+ (CGRect)frame:(CGRect)frame expantToRight:(CGFloat)newRight;
+ (CGRect)frame:(CGRect)frame expantToLeft:(CGFloat)newLeft andRight:(CGFloat)newRight;

+ (UIImage *)convertImageToGrayScale:(UIImage *)image;
+ (NSString *)convertToString:(id)object;
+ (NSString *)localizedBoolean:(BOOL)value;

+ (BOOL)string:(NSString *)firstString isEqualToString:(NSString *)secondString;

+ (BOOL)isIPad;

struct SoftwareVersionRange makeSoftwareVersionRange(NSUInteger min, NSUInteger max);

void drawLinearGradient(CGContextRef context, CGRect rect, CGColorRef startColor, 
                        CGColorRef  endColor);

@end
