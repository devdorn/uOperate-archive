//
//  Helper.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "RequestFilter.h"
#import "ActionCommand.h"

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
+ (NSString *)booleanToString:(BOOL)value;
+ (NSNumber *)numberWithString:(NSString *)string;
//+ (NSString *)stringFromYesNoType:(YesNoType)yesNoType;
+ (NSString *)getDatePortionFromDate:(NSDate *)date;
+ (NSString *)getTimePortionFromDate:(NSDate *)date;

+ (NSString *)localizedStringWithLocalisationPrefix:(NSString *)prefix;
+ (NSString *)localizedString:(NSString *)string withLocalisationPrefix:(NSString *)prefix;

+ (BOOL)isIPad;

+ (BOOL)string:(NSString *)firstString isEqualToString:(NSString *)secondString;
+ (NSString *)stringWithSpacesQuoted:(NSString *)string;
+ (NSString *)stringWithOutSpaces:(NSString *)string;

+ (NSArray *)filterArray:(NSArray *)sourceArray withKey:(NSString *)key hasValue:(id)value;
+ (NSArray *)filterArray:(NSArray *)sourceArray withKey:(NSString *)key containsValue:(NSString *)value;
+ (NSArray *)filterArray:(NSArray *)array withDictionary:(NSDictionary *)filters;
+ (NSArray *)filterArray:(NSArray *)array withKey:(NSString *)key withOrValues:(NSArray *)orValues;
+ (NSArray *)filterArray:(NSArray *)array withDictionary:(NSDictionary *)filters withOR:(BOOL)withOR;
+ (NSArray *)filterArray:(NSArray *)array withDictionary:(NSDictionary *)filters withOR:(BOOL)withOR andExactMatch:(BOOL)exactMatch;
+ (NSArray *)filterArray:(NSArray *)sourceArray usingRequestFilter:(RequestFilter *)requestFilter;
+ (NSArray *)pageArray:(NSArray *)sourceArray usingRequestFilter:(RequestFilter *)requestFilter;

+ (NSString *)textForLibraryVolumesSelectionMode:(LibraryVolumesSelectionMode)libraryVolumesSelectionMode;
+ (LibraryVolumesSelectionMode)libraryVolumeSelectionModeForText:(NSString *)selectionModeText;

+ (NSString *)textForSortDirection:(SortDirection)sortDirection;
+ (SortDirection)sortDirectionForText:(NSString *)sortDirectionText;

+ (NSUInteger)maxSelectedItemsForLibraryVolumesSelectionMode:(LibraryVolumesSelectionMode)libraryVolumesSelectionMode;

+ (NSURL *)smartURLForString:(NSString *)str;
+ (void)resizeScrollView:(UIScrollView *)view onController:(UIViewController *)controller forKeyboardNotification:(NSNotification *)notification;

+ (CGFloat)degreesToRadians:(CGFloat) degrees;
+ (CGFloat)radiansToDegrees:(CGFloat) radians;
+ (int)getPart:(int)part fromOperationIdentifier:(int)identifier;
+ (BOOL)isValidOperationIdentifier:(int)operationIdentifier forPart:(int)part
                 inIdentifiersList:(NSArray *)capabilityIdentifiers;
+ (BOOL)isValidOperationIdentifier:(int)operationIdentifier
                 inIdentifiersList:(NSArray *)capabilityIdentifiers;
+ (NSString *)accessibilityValueForObject:(id)object staticValue:(NSString *)staticValue;

+ (void)showCommandExecutionResultDialog:(id)resultData forUIViewController:(UIViewController *)currentViewController;

void drawLinearGradient(CGContextRef context, CGRect rect, CGColorRef startColor,
                        CGColorRef  endColor);
@end