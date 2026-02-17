//
//  Helper.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Common.h"
#import <QuartzCore/QuartzCore.h>
#import "Capability.h"
#import "ExecutionResultViewController.h"

@implementation Common

+ (CGRect)frame:(CGRect)frame expantToLeft:(CGFloat)newLeft andRight:(CGFloat)newRight {
    CGFloat newX = frame.origin.x;
    CGFloat newWidth = frame.size.width;
    
    if (newLeft != frame.origin.x) {
        newX = newLeft;
        if (newLeft < frame.origin.x) {
            newWidth += (frame.origin.x - newLeft);
        }else {
            newWidth -= newLeft;
        }
    }
    
    if (newRight != frame.origin.x) {
        if (newRight > frame.origin.x) {
            newWidth +=  (newRight - frame.origin.x) - frame.size.width;
        } else {
            newWidth -= newRight;
        }
    }
    
    return CGRectMake(newX, 
                      frame.origin.y, 
                      newWidth, 
                      frame.size.height);
}

+ (CGRect)frame:(CGRect)frame expantToLeft:(CGFloat)newLeft {
    return [Common frame:frame expantToLeft:newLeft andRight:frame.origin.x + frame.size.width];
}

+ (CGRect)frame:(CGRect)frame expantToRight:(CGFloat)newRight {
    return [Common frame:frame expantToLeft:frame.origin.x andRight:newRight];    
}
    

+ (CGRect)frame:(CGRect)frame withNewX:(CGFloat)x {
    return [Common frame:frame withNewX:x andNewY:frame.origin.y];
}

+ (CGRect)frame:(CGRect)frame withNewY:(CGFloat)y {
    return [Common frame:frame withNewX:frame.origin.x andNewY:y];
}

+ (CGRect)frame:(CGRect)frame withNewX:(CGFloat)x andNewY:(CGFloat)y {
    return CGRectMake(x, y, frame.size.width, frame.size.height);
}


+ (UIImage *)convertImageToGrayScale:(UIImage *)image {
    // Create image rectangle with current image width/height
    CGRect imageRect = CGRectMake(0, 0, image.size.width, image.size.height);
    
    // Grayscale color space
    CGColorSpaceRef colorSpace = CGColorSpaceCreateDeviceGray();
    
    // Create bitmap content with current image size and grayscale colorspace
    CGContextRef context = CGBitmapContextCreate(nil, image.size.width, image.size.height, 8, 0, colorSpace, kCGImageAlphaNone);
    
    // Draw image into current context, with specified rectangle
    // using previously defined context (with grayscale colorspace)
    CGContextDrawImage(context, imageRect, [image CGImage]);
    
    // Create bitmap image info from pixel data in current context
    CGImageRef imageRef = CGBitmapContextCreateImage(context);
    
    // Create a new UIImage object  
    UIImage *newImage = [UIImage imageWithCGImage:imageRef];
    
    // Release colorspace, context and bitmap information
    CGColorSpaceRelease(colorSpace);
    CGContextRelease(context);
    CFRelease(imageRef);
    
    // Return the new grayscale image
    return newImage;
}

+ (NSString *)convertToString:(id)object {
    NSString *result = [object description];
    
    if ([object isKindOfClass:[NSDate class]]) {
        static NSDateFormatter *dateFormatter = nil;
        if (!dateFormatter) {
            dateFormatter = [[NSDateFormatter alloc]init];
            //[dateFormatter setDateFormat:@"EEE, dd MMM yyyy HH:mm:ssz"];
            [dateFormatter setDateStyle:NSDateFormatterShortStyle];
            [dateFormatter setTimeStyle:NSDateFormatterShortStyle];
        }
        result = [dateFormatter stringFromDate:(NSDate *)object];
    }
    
    if ([object isKindOfClass:[NSDecimalNumber class]]) {
        result =  [((NSDecimalNumber *)object) descriptionWithLocale:[NSLocale currentLocale]];
    }
    
    return result;
}

+ (NSString *)getDatePortionFromDate:(NSDate *)date {
    NSString *dateString;

    static NSDateFormatter *dateFormatter = nil;
    if (!dateFormatter) {
        dateFormatter = [[NSDateFormatter alloc] init];
        [dateFormatter setDateFormat:@"MM/dd/yyyy"];
    }

    dateString = [dateFormatter stringFromDate:date];
    
    return dateString;
}

+ (NSString *)getTimePortionFromDate:(NSDate *)date {
    NSString *dateString;
    
    static NSDateFormatter *dateFormatter = nil;
    if (!dateFormatter) {
        dateFormatter = [[NSDateFormatter alloc] init];
        [dateFormatter setDateFormat:@"HH:mm:ss"];
    }
    
    dateString = [dateFormatter stringFromDate:date];
    
    return dateString;
}


+ (NSString *)localizedBoolean:(BOOL)value {
    if (value) {
        return [Common localizedString:@"Yes" withLocalisationPrefix:@"Simple"];
    } else {
        return [Common localizedString:@"No" withLocalisationPrefix:@"Simple"];
    }
}

+ (NSString *)booleanToString:(BOOL)value {
    return (value) ? @"Yes" : @"No";
}

+ (NSString *)localizedStringWithLocalisationPrefix:(NSString *)prefix {
    return [Common localizedString:nil withLocalisationPrefix:prefix];
}

+ (NSString *)localizedString:(NSString *)string withLocalisationPrefix:(NSString *)prefix {
    NSString *localisationKey;
    // if we don't have a string, we use only the prefix as key (used e.g. for long text strings)
    if (string) {
        localisationKey = [NSString stringWithFormat:@"%@.%@", prefix, string];
    } else {
        localisationKey = prefix;
    }
    
//    XLog(@"localisationKey = %@ prefix = %@",localisationKey, prefix);
    
    NSString *localizedString = NSLocalizedString(localisationKey, nil);
    
    if ([localisationKey isEqualToString:localizedString]) {
        // key comes back, we don't have any localisation
        if (string) {
            localizedString = string;
        } else {
            localizedString = @"";
        }
    }
    
    return localizedString;
}

+ (NSNumber *)numberWithString:(NSString *)string {
    NSNumberFormatter * f = [[NSNumberFormatter alloc] init];
    return [f numberFromString:string];
}

//+ (NSString *)stringFromYesNoType:(YesNoType)yesNoType {
//    NSString *result = @"";
//    switch (yesNoType) {
//        case YesNoTypeNo: {
//            result = @"No";
//            break;
//        }
//        case YesNoTypeYes: {
//            result = @"Yes";
//            break;
//        }
//        case YesNoTypeUncertain: {
//            result = @"Uncertain";
//            break;
//        }
//    }
//    
//    return result;
//}

+ (BOOL)isIPad {
    return ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad);
}

+ (BOOL)string:(NSString *)firstString isEqualToString:(NSString *)secondString {
    if ((firstString && !secondString) || (!firstString && secondString)) {
        return NO;
    }
    return ([[firstString lowercaseString] isEqualToString:[secondString lowercaseString]]);
}

+ (NSString *)stringWithSpacesQuoted:(NSString *)string {
    if (!string) {
        return nil;
    }
    
    NSString *trimmedString = [string stringByTrimmingCharactersInSet:
                               [NSCharacterSet whitespaceCharacterSet]];
    
    if ([trimmedString componentsSeparatedByString:@" "].count > 1) {
        string = [NSString stringWithFormat:@"\"%@\"",
                  [string stringByReplacingOccurrencesOfString:@"\"" withString:@"\"\""]];
    }
    
    return string;
}

+ (NSString *)stringWithOutSpaces:(NSString *)string {
    NSString *trimmedString = [string
                           stringByReplacingOccurrencesOfString:@" " withString:@""];
    return trimmedString;
}

+ (NSArray *)filterArray:(NSArray *)sourceArray withKey:(NSString *)key hasValue:(id)value {
    return [self filterArray:sourceArray
              withDictionary:[[NSDictionary alloc] initWithObjectsAndKeys:value, key, nil]
                      withOR:NO
               andExactMatch:YES];
}

+ (NSArray *)filterArray:(NSArray *)sourceArray withKey:(NSString *)key containsValue:(id)value {
    return [self filterArray:sourceArray withDictionary:[[NSDictionary alloc] initWithObjectsAndKeys:value, key, nil]];
}

+ (NSArray *)filterArray:(NSArray *)array withDictionary:(NSDictionary *)filters {
    // Default AND-ing
    return [Common filterArray:array withDictionary:filters withOR:NO];
}

+ (NSArray *)filterArray:(NSArray *)array withDictionary:(NSDictionary *)filters withOR:(BOOL)withOR {
    return [Common filterArray:array withDictionary:filters withOR:withOR andExactMatch:NO];
}

+ (NSArray *)filterArray:(NSArray *)array withKey:(NSString *)key withOrValues:(NSArray *)orValues {
   NSMutableArray *subpredicates = [[NSMutableArray alloc] init];
    
    if (!array.count) {
        return array;
    }
    
    NSArray *result;
    
    for (id value in orValues) {
        if ([value isKindOfClass:[NSString class]]) {
            [subpredicates addObject: [NSPredicate predicateWithFormat:@"%K ==[cd] %@", key, value]];
        } else  if ([value isKindOfClass:[NSNumber class]]) {
            [subpredicates addObject: [NSPredicate predicateWithFormat:@"%K == %@", key, value]];
        }
    }
    
    if (subpredicates.count) {
        NSPredicate *filter = [NSCompoundPredicate orPredicateWithSubpredicates:subpredicates];
        result =  [array filteredArrayUsingPredicate:filter];
    } else {
        result =  array;
    }
    
    return result;
}

+ (NSArray *)filterArray:(NSArray *)array withDictionary:(NSDictionary *)filters withOR:(BOOL)withOR andExactMatch:(BOOL)exactMatch{
    
    if (!array.count) {
        return array;
    }
    
    NSMutableArray *subpredicates = [[NSMutableArray alloc] init];
    NSArray *result = array;
    
    if (filters) {
        for (NSString *key in filters.allKeys) {
            if ([[filters objectForKey:key] isKindOfClass:[NSArray class]]) {
                result = [self filterArray:result withKey:key withOrValues:[filters objectForKey:key]];
                continue;
            }
            if (exactMatch) {
                id val = [filters objectForKey:key];
                if ([val isKindOfClass:[NSString class]]) {
                    [subpredicates addObject: [NSPredicate predicateWithFormat:@"%K ==[cd] %@", key, val]];
                } else  if ([val isKindOfClass:[NSNumber class]]) {
                    [subpredicates addObject: [NSPredicate predicateWithFormat:@"%K == %@", key, val]];
                }
            } else {
                [subpredicates addObject: [NSPredicate predicateWithFormat:@"%K CONTAINS[cd] %@", key, [filters objectForKey:key]]];
            }
        }
    }
    
    if (subpredicates.count) {
        NSPredicate *filter;
        if (withOR) {
            filter = [NSCompoundPredicate orPredicateWithSubpredicates:subpredicates];      
        } else {
            filter = [NSCompoundPredicate andPredicateWithSubpredicates:subpredicates];    
        }
        
        result =  [result filteredArrayUsingPredicate:filter];
    } else {
        result =  result;
    }
    
    return result;
}

+ (NSArray *)filterArray:(NSArray *)sourceArray usingRequestFilter:(RequestFilter *)requestFilter {
    NSMutableArray *filteredArray = [sourceArray mutableCopy];
    
    // sort data
    if (requestFilter.orderBy) {
        NSSortDescriptor *sortDescriptor = [[NSSortDescriptor alloc] initWithKey:requestFilter.orderBy
                                                                       ascending: (requestFilter.sortDirection == SortDirectionAscending)];
        [filteredArray sortUsingDescriptors:[NSArray arrayWithObject:sortDescriptor]];
    }
    
    // filter data
    if (requestFilter.filter) {
        filteredArray = [[Common filterArray:filteredArray
                              withDictionary:requestFilter.filter
                                      withOR:NO
                               andExactMatch:YES] mutableCopy];
    }
    
    // limit data
    NSArray *result = [self pageArray:filteredArray usingRequestFilter:requestFilter];
    
    return result;
}

+ (NSArray *)pageArray:(NSArray *)sourceArray usingRequestFilter:(RequestFilter *)requestFilter {

    if (requestFilter.pageIndex == 0 && requestFilter.pageSize == 0) {
        return sourceArray;
    }
    
    // limit data
    NSMutableArray *result = [[NSMutableArray alloc] init];
    NSUInteger start = (requestFilter.pageIndex * requestFilter.pageSize);
    NSUInteger end = MIN(sourceArray.count, (start + requestFilter.pageSize));
    if (end == 0) {
        end = sourceArray.count;
    }
    
    for (int i = start; i < end; i++) {
        [result addObject:[sourceArray objectAtIndex:i]];
    }
    
    return result;
}

+ (NSString *)textForLibraryVolumesSelectionMode:(LibraryVolumesSelectionMode)libraryVolumesSelectionMode {
    NSString *result;
    
    switch (libraryVolumesSelectionMode) {
        case LibraryVolumesSelectionModeVolumeName: {
            result = @"volume_name";
            break;
        }
        case LibraryVolumesSelectionModeVOLRange: {
            result = @"VOLRange";
            break;
        }
        case LibraryVolumesSelectionModeVOLList: {
            result = @"VOLList";
            break;
        }
        default:
            break;
    }
    return result;
}

+ (LibraryVolumesSelectionMode)libraryVolumeSelectionModeForText:(NSString *)selectionModeText {
    LibraryVolumesSelectionMode result = LibraryVolumesSelectionModeNone;
    
    if ([selectionModeText isEqualToString:
         [Common textForLibraryVolumesSelectionMode:LibraryVolumesSelectionModeVolumeName]]) {
        result = LibraryVolumesSelectionModeVolumeName;
    } else if ([selectionModeText isEqualToString:
                [Common textForLibraryVolumesSelectionMode:LibraryVolumesSelectionModeVOLRange]]) {
        result = LibraryVolumesSelectionModeVOLRange;
    } else if ([selectionModeText isEqualToString:
                [Common textForLibraryVolumesSelectionMode:LibraryVolumesSelectionModeVOLList]]) {
        result = LibraryVolumesSelectionModeVOLList;
    }
    
    return result;
}

+ (NSString *)textForSortDirection:(SortDirection)sortDirection {
    return ((sortDirection == SortDirectionAscending) ? @"Ascending" : @"Descending");
}

+ (SortDirection)sortDirectionForText:(NSString *)sortDirectionText {
    return ((sortDirectionText == [Common textForSortDirection:SortDirectionAscending]) ? SortDirectionAscending : SortDirectionDescending);
}


+ (NSUInteger)maxSelectedItemsForLibraryVolumesSelectionMode:(LibraryVolumesSelectionMode)libraryVolumesSelectionMode {
    NSUInteger maxSelectedItems;
    
    switch (libraryVolumesSelectionMode) {
        case LibraryVolumesSelectionModeVOLList:{
            // 2-n
            maxSelectedItems = NSUIntegerMax;
            break;
        }
        case LibraryVolumesSelectionModeVOLRange :{
            // 1,2
            maxSelectedItems = 2;
            break;
        }
        case LibraryVolumesSelectionModeVolumeName :{
            // 1
            maxSelectedItems = 1;
            break;
        }
        default:
            maxSelectedItems = 0;
            break;
    }
    
    return maxSelectedItems;
}

+ (NSURL *)smartURLForString:(NSString *)str{
    NSURL *     result;
    NSString *  trimmedStr;
    NSRange     schemeMarkerRange;
    NSString *  scheme;
    
    assert(str != nil);
    
    result = nil;
    
    trimmedStr = [str stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
    if ( (trimmedStr != nil) && (trimmedStr.length != 0) ) {
        NSString *lastChar = [trimmedStr substringFromIndex:[trimmedStr length] - 1];
        // we don't want trailing slashes
        if ([lastChar isEqualToString:@"/"]) {
            trimmedStr = [trimmedStr substringToIndex:[trimmedStr length] - 1];
        }

        schemeMarkerRange = [trimmedStr rangeOfString:@"://"];
        
        if (schemeMarkerRange.location == NSNotFound) {
            result = [NSURL URLWithString:[NSString stringWithFormat:@"https://%@", trimmedStr]];
        } else {
            scheme = [trimmedStr substringWithRange:NSMakeRange(0, schemeMarkerRange.location)];
            assert(scheme != nil);
            
            if (([scheme compare:@"https" options:NSCaseInsensitiveSearch] == NSOrderedSame) ) {
                result = [NSURL URLWithString:trimmedStr];
            } else {
                // It looks like this is some unsupported URL scheme.
            }
        }
    }
    
    
    return result;
}

+ (void)resizeScrollView:(UIScrollView *)view onController:(UIViewController *)controller forKeyboardNotification:(NSNotification *)notification {
    // still under development!!
    return;
    
    // TODO: calculate popop Dialog!! ON iPad the scrollheight is toooo height!
    // TODO: works not on every dialog (see label libvol search)
    // TODO: it seems, that the view does not scroll to the start positionen, after keyboard hide. Check this!
    
    CGRect frameBegin = [[[notification userInfo] objectForKey:UIKeyboardFrameBeginUserInfoKey] CGRectValue];
    CGRect frameEnd = [[[notification userInfo] objectForKey:UIKeyboardFrameEndUserInfoKey] CGRectValue];

    XLog(@"frameBegin = %@", NSStringFromCGRect(frameBegin));
    XLog(@"frameEnd = %@", NSStringFromCGRect(frameEnd));

    NSTimeInterval animationDuration;
    UIViewAnimationCurve animationCurve;

    NSDictionary *userInfo = [notification userInfo];
    [[userInfo objectForKey:UIKeyboardAnimationCurveUserInfoKey] getValue:&animationCurve];
    [[userInfo objectForKey:UIKeyboardAnimationDurationUserInfoKey] getValue:&animationDuration];
    
    CGRect keyboardEndFrame = [[userInfo objectForKey:UIKeyboardFrameEndUserInfoKey] CGRectValue];
    
    CGFloat heightForViewShift = keyboardEndFrame.size.height;

    UIInterfaceOrientation orientation = [[UIDevice currentDevice] orientation];

    if (UIInterfaceOrientationIsLandscape(orientation)) {
        heightForViewShift = keyboardEndFrame.size.width;
    }
    
    XLog(@"keyboardEndFrame.size.height=%f, heightForViewShift=%f",
         keyboardEndFrame.size.height, heightForViewShift);
    
    
    if ([[notification name] isEqualToString:UIKeyboardWillShowNotification]) {
        [UIView beginAnimations:nil context:nil];
        [UIView setAnimationDuration:animationDuration];
        [UIView setAnimationCurve:animationCurve];
        
        UIEdgeInsets contentInsets = UIEdgeInsetsMake(0, 0, heightForViewShift, 0);
        view.contentInset = contentInsets;
        view.scrollIndicatorInsets = contentInsets;

        CGRect nonKeyboardRect = view.frame;
        nonKeyboardRect.size.height -= heightForViewShift;
        XLog(@"Searching for a firstResponder not inside our nonKeyboardRect (%f, %f, %f, %f)",
             nonKeyboardRect.origin.x, nonKeyboardRect.origin.y,
             nonKeyboardRect.size.width, nonKeyboardRect.size.height);
        
        UIView *firstResponder = [view findFirstResponder];
        if (firstResponder) {
            CGRect firstResponderFrame = firstResponder.frame;
            
            XLog(@"Found firstResponder=%@ at (%f, %f, %f, %f)", firstResponder,
                 firstResponderFrame.origin.x, firstResponderFrame.origin.y,
                 firstResponderFrame.size.width, firstResponderFrame.size.width);
            
            if (![firstResponder.superview isEqual:view]) {
                firstResponderFrame = [firstResponder.superview convertRect:firstResponderFrame toView:view];
                XLog(@"firstResponder (%@) frame is not in tableView's coordinate system. Coverted to (%f, %f, %f, %f)",
                     firstResponder, firstResponderFrame.origin.x, firstResponderFrame.origin.y,
                     firstResponderFrame.size.width, firstResponderFrame.size.height);
            }
            
            if (!CGRectContainsPoint(nonKeyboardRect, firstResponderFrame.origin)) {
                XLog(@"firstResponder (%@) is underneath keyboard. Beginning scroll of tableView to show", firstResponder);
                [view scrollRectToVisible:firstResponderFrame animated:YES];
            }
        }
        [UIView commitAnimations];
        
    } else if ([[notification name] isEqualToString:UIKeyboardWillHideNotification]) {
        [UIView beginAnimations:nil context:nil];
        [UIView setAnimationDuration:animationDuration];
        [UIView setAnimationCurve:animationCurve];
        UIEdgeInsets contentInsets = UIEdgeInsetsZero;
        view.contentInset = contentInsets;
        view.scrollIndicatorInsets = contentInsets;
        [UIView commitAnimations];
    }

}

//- (void)adjustToKeyboardBounds:(CGRect)bounds {
//    CGRect screenBounds = [[UIScreen mainScreen] bounds];
//    CGFloat height = CGRectGetHeight(screenBounds) - CGRectGetHeight(bounds);
//    
//    CGRect frame = self.frame;
//    frame.origin.y = (height - CGRectGetHeight(self.bounds)) / 2.0;
//    
//    if (CGRectGetMinY(frame) < 0) {
//        NSLog(@"warning: dialog is clipped, origin negative (%f)", CGRectGetMinY(frame));
//    }
//    
//    [UIView animateWithDuration:kCODialogAnimationDuration delay:0 options:UIViewAnimationOptionBeginFromCurrentState animations:^{
//        self.frame = frame;
//    } completion:^(BOOL finished) {
//        // stub
//    }];
//}


+ (int)getPart:(int)part fromOperationIdentifier:(int)identifier {
    int digit;
    int n = identifier;
    int count = -1;
    int result = -1;
    
    while (count < part || n) {
        digit = n % 100;
        n /= 100;
        count++;
        if (part == count) {
            result =  digit;
            break;
        }
    }
    return result;
}


+ (BOOL)isValidOperationIdentifier:(int)operationIdentifier forPart:(int)part
                 inIdentifiersList:(NSArray *)capabilityIdentifiers {

    NSUInteger idx = NSNotFound;
    
    if (part == CapabilityPartAction) {
        // we have to check all
        idx = [capabilityIdentifiers indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
            if ([obj isKindOfClass:[Capability class]]) {
                if (((Capability *)obj).identifier == operationIdentifier) {
                    *stop = YES;
                    return YES;
                }
            }
            return NO;
        }];
    } else if (part == CapabilityPartMenuItem) {
        idx = [capabilityIdentifiers indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
            if ([obj isKindOfClass:[Capability class]]) {
                if ([Common getPart:CapabilityPartMenuGroup fromOperationIdentifier:((Capability *)obj).identifier]
                     ==
                    [Common getPart:CapabilityPartMenuGroup fromOperationIdentifier:operationIdentifier]
                    
                    &&
                    
                    [Common getPart:CapabilityPartMenuItem fromOperationIdentifier:((Capability *)obj).identifier]
                    ==
                    [Common getPart:CapabilityPartMenuItem fromOperationIdentifier:operationIdentifier]
                    )
                {
                    *stop = YES;
                    return YES;
                }
            }
            return NO;
        }];
    } else {
        idx = [capabilityIdentifiers indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
            if ([obj isKindOfClass:[Capability class]]) {
                if ([obj isKindOfClass:[Capability class]]) {
                    if ([Common getPart:CapabilityPartMenuGroup fromOperationIdentifier:((Capability *)obj).identifier]
                        ==
                        [Common getPart:CapabilityPartMenuGroup fromOperationIdentifier:operationIdentifier])
                    {
                        *stop = YES;
                        return YES;
                    }
                }
            }
            return NO;
        }];

    }
    return (idx != NSNotFound);
}

+ (BOOL)isValidOperationIdentifier:(int)operationIdentifier inIdentifiersList:(NSArray *)capabilityIdentifiers {
    NSUInteger idx = [capabilityIdentifiers indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
        if ([obj isKindOfClass:[Capability class]]) {
            if (((Capability *)obj).identifier == operationIdentifier) {
                *stop = YES;
                return YES;
            }
        }
        return NO;
    }];
    return (idx != NSNotFound);
}


+ (CGFloat)degreesToRadians:(CGFloat) degrees{
    return degrees * M_PI / 180;
}

+ (CGFloat)radiansToDegrees:(CGFloat) radians{
    return radians * 180 / M_PI;
}

+ (NSString *)accessibilityValueForObject:(id)object staticValue:(NSString *)staticValue {
    // we only want to inspect the object for testing!
#if RUN_KIF_TESTS
    return [object toString];
#else
    // if we have a static value set, use it
    if (staticValue.length) {
        return staticValue;
    }
    return @"";
#endif
    
}

+ (void)showCommandExecutionResultDialog:(NSArray *)resultData
                     forUIViewController:(UIViewController *)currentViewController {
    ExecutionResultViewController *resultController = [[ExecutionResultViewController alloc] initWithTitle:[Common localizedStringWithLocalisationPrefix:@"CommandExecutionResultDialog.title"] andResults:resultData];
    
    UINavigationController *navigationController = [[UINavigationController alloc]
                            initWithRootViewController:resultController];
    [navigationController setModalPresentationStyle:UIModalPresentationFormSheet];
    [navigationController setModalTransitionStyle:UIModalTransitionStyleCoverVertical];
    [currentViewController presentViewController:navigationController animated:YES completion: nil];
}

void drawLinearGradient(CGContextRef context, CGRect rect, CGColorRef startColor,
                        CGColorRef  endColor) {
    CGColorSpaceRef colorSpace = CGColorSpaceCreateDeviceRGB();
    CGFloat locations[] = { 0.0, 1.0 };
    
    NSArray *colors = [NSArray arrayWithObjects:(__bridge id)startColor, (__bridge id)endColor, nil];
    
    CGGradientRef gradient = CGGradientCreateWithColors(colorSpace, 
                                                        (__bridge CFArrayRef) colors, locations);
    
    CGPoint startPoint = CGPointMake(CGRectGetMidX(rect), CGRectGetMinY(rect));
    CGPoint endPoint = CGPointMake(CGRectGetMidX(rect), CGRectGetMaxY(rect));
    
    CGContextSaveGState(context);
    CGContextAddRect(context, rect);
    CGContextClip(context);
    CGContextDrawLinearGradient(context, gradient, startPoint, endPoint, 0);
    CGContextRestoreGState(context);
    
    CGGradientRelease(gradient);
    CGColorSpaceRelease(colorSpace);
}

@end
