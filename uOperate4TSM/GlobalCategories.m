//
//  NSObject+GlobalCategories.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "GlobalCategories.h"

@implementation UINavigationController (DelegateAutomaticDismissKeyboard)

- (BOOL)disablesAutomaticKeyboardDismissal {
    return [self.topViewController disablesAutomaticKeyboardDismissal];
}

@end