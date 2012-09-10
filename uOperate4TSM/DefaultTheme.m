//
//  DefaultTheme.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "DefaultTheme.h"

@implementation DefaultTheme

- (UIColor *)mainColor {
    return nil;
}

- (UIColor *)highlightColor {
    return nil;
}

- (UIColor *)shadowColor {
    return nil;
}

- (UIColor *)backgroundColor {
    return nil;
}

- (UIColor *)baseTintColor {
    return nil;
}

- (UIColor *)accentTintColor {
    return nil;
}

- (CGSize)shadowOffset {
    return CGSizeZero;
}

- (UIImage *)navigationBackgroundForBarMetrics:(UIBarMetrics)metrics {
    return nil;
}

- (UIImage *)barButtonBackgroundForState:(UIControlState)state style:(UIBarButtonItemStyle)style barMetrics:(UIBarMetrics)barMetrics {
    return nil;
}

- (UIImage *)backBackgroundForState:(UIControlState)state barMetrics:(UIBarMetrics)barMetrics {
    return nil;
}

- (UIImage *)toolbarBackgroundForBarMetrics:(UIBarMetrics)metrics {
    return nil;
}

- (UIImage *)tableBackground {
    return nil;
}

- (UIImage *)buttonBackgroundForState:(UIControlState)state {
    return nil;
}

- (UIImage *)backgroundImageForServerMenuSelected:(BOOL)selected {
    
    NSString *name = @"server_menu_bg";
    
    if (selected) {
        name = [name stringByAppendingString:@"_selected"];
    }
    
    return [UIImage imageNamed:name];
}

- (UIColor *)textColorForServerMenuSelected:(BOOL)selected {
    return (selected) ? [UIColor colorWithHex:0x2D3030] : [UIColor whiteColor];
}

- (UIImageView *)backgroundImageViewForServerMenu {
    return [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"rack"]];
}

@end
