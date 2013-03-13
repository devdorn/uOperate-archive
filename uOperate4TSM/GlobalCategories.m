//
//  NSObject+GlobalCategories.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "GlobalCategories.h"
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>

#pragma mark - UINavigationController (DelegateAutomaticDismissKeyboard)
@implementation UINavigationController (DelegateAutomaticDismissKeyboard)

- (BOOL)disablesAutomaticKeyboardDismissal {
    return [self.topViewController disablesAutomaticKeyboardDismissal];
}

@end

#pragma mark - UITextField (InputValidationVisualisation) 
@implementation UITextField (InputValidationVisualisation)

- (void)showInputValidationVisualisationWithResult:(BOOL)validationResult {
    if (!self.leftView) {
        CGFloat halfSize = self.frame.size.height / 2;
        CGRect frame = CGRectMake(0.0, 0.0, halfSize, halfSize);
        self.leftView = [[UIView alloc] initWithFrame:frame];
        self.leftView.layer.cornerRadius = halfSize;
    }
    
    if (validationResult) {
        self.leftView.backgroundColor = [[UTThemeManager sharedTheme]validationValidColor];
    } else {
        self.leftView.backgroundColor = [[UTThemeManager sharedTheme]validationErrorColor];
    }
}

- (void)hideInputValidationVisualisation {
    self.leftView = nil;
}

@end

#pragma mark - UITextField (KeyedUITextField)

//http://developer.apple.com/library/ios/#documentation/cocoa/conceptual/objectivec/Chapters/ocAssociativeReferences.html
//http://inchoo.net/mobile-development/iphone-development/how-to-add-a-property-via-class-category/

NSString * const kKeyedUITextFieldKey = @"KeyedUITextFieldKey";

@implementation UITextField (KeyedUITextField)
@dynamic key;

- (void)setKey:(NSString *)key {
    objc_setAssociatedObject(self, (__bridge const void *)(kKeyedUITextFieldKey), key, OBJC_ASSOCIATION_ASSIGN);
}

- (NSString *)key {
    return objc_getAssociatedObject(self, (__bridge const void *)(kKeyedUITextFieldKey));
}
@end

#pragma mark - UIApplication (NetworkActivityIndicator)
static NSInteger _networkActivityCount = 0;

@implementation UIApplication (NetworkActivityIndicator)

-(void)refreshNetworkActivityIndicator{
    if (![NSThread isMainThread])  {
        [self performSelectorOnMainThread:@selector(refreshNetworkActivityIndicator) withObject:nil waitUntilDone:NO];
        return;
    }
    self.networkActivityIndicatorVisible = (_networkActivityCount > 0);
}

-(void)pushNetworkActivity{
    @synchronized(self)    {
        _networkActivityCount++;
    }
    [self refreshNetworkActivityIndicator];
}

-(void)popNetworkActivity {
    @synchronized(self) {
        if (_networkActivityCount > 0)
            _networkActivityCount--;
        else
            _networkActivityCount = 0;
        [self refreshNetworkActivityIndicator];
    }
}

@end

#pragma mark - NSMutableArray (MoveArray)
@implementation NSMutableArray (MoveArray)

- (void)moveObjectFromIndex:(NSUInteger)from toIndex:(NSUInteger)to {
    if (to != from) {
        id obj = [self objectAtIndex:from];
        [self removeObjectAtIndex:from];
        if (to >= [self count]) {
            [self addObject:obj];
        } else {
            [self insertObject:obj atIndex:to];
        }
    }
}
@end

#pragma mark - AlertView 
static char DISMISS_IDENTIFER;
static char CANCEL_IDENTIFER;

@implementation UIAlertView (Block)

@dynamic cancelBlock;
@dynamic dismissBlock;

- (void)setDismissBlock:(DismissBlock)dismissBlock {
    objc_setAssociatedObject(self, &DISMISS_IDENTIFER, dismissBlock, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (DismissBlock)dismissBlock {
    return objc_getAssociatedObject(self, &DISMISS_IDENTIFER);
}

- (void)setCancelBlock:(CancelBlock)cancelBlock {
    objc_setAssociatedObject(self, &CANCEL_IDENTIFER, cancelBlock, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (CancelBlock)cancelBlock {
    return objc_getAssociatedObject(self, &CANCEL_IDENTIFER);
}


+ (UIAlertView *) alertViewWithTitle:(NSString*) title
                            message:(NSString*) message
                  cancelButtonTitle:(NSString*) cancelButtonTitle
                  otherButtonTitles:(NSArray*) otherButtons
                          onDismiss:(DismissBlock) dismissed
                           onCancel:(CancelBlock) cancelled {
    
    UIAlertView *alert = [[UIAlertView alloc] initWithTitle:title
                                                    message:message
                                                   delegate:[self class]
                                          cancelButtonTitle:cancelButtonTitle
                                          otherButtonTitles:nil];
    
    [alert setDismissBlock:dismissed];
    [alert setCancelBlock:cancelled];
    
    for(NSString *buttonTitle in otherButtons)
        [alert addButtonWithTitle:buttonTitle];

    return alert;
}

+ (void)alertView:(UIAlertView*) alertView didDismissWithButtonIndex:(NSInteger) buttonIndex {
    
	if(buttonIndex == [alertView cancelButtonIndex])
	{
		if (alertView.cancelBlock) {
            alertView.cancelBlock();
        }
	}
    else
    {
        if (alertView.dismissBlock) {
            alertView.dismissBlock(buttonIndex - 1); // cancel button is button 0
        }
    }
}
@end

#pragma mark - UIView (FindFirstResponder)
@implementation UIView (FindFirstResponder)

- (UIView *)findFirstResponder
{
    if (self.isFirstResponder) {
        return self;
    }
    
    for (UIView *subView in self.subviews) {
        UIView *firstResponder = [subView findFirstResponder];
        if (firstResponder != nil) {
            return firstResponder;
        }
    }
    return nil;
}

@end

#pragma mark - NSObject (ToString)
@implementation  NSObject (ToString)

- (NSString *)toString{
//    NSStringFromClass([self class])
    NSMutableString *result = [[NSMutableString alloc]init];
    
    unsigned ivarCount = 0;
    objc_property_t *propertyList = class_copyPropertyList([self class], &ivarCount );
    
    for (unsigned i = 0; i < ivarCount; i++) {
        NSString *varName = [NSString stringWithUTF8String: property_getName(propertyList[i])];
        [result appendFormat: @"%@=%@", varName, [self valueForKey: varName]];
        if (i < ivarCount -1) {
            [result appendString:@";"];
        }
    }
    
    free(propertyList);
    return result;
}

@end

#pragma mark - Date

@implementation NSDate (DateCategory)

+ (NSDate *)dateWithYear:(NSInteger)year month:(NSInteger)month day:(NSInteger)day {
    NSCalendar *calendar = [[NSCalendar alloc] initWithCalendarIdentifier:NSGregorianCalendar];
    NSDateComponents *components = [[NSDateComponents alloc] init];
    [components setYear:year];
    [components setMonth:month];
    [components setDay:day];
    return [calendar dateFromComponents:components];
}

@end
