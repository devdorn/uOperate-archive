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
    return [UIColor whiteColor] /*[UIColor colorWithWhite:0.9f alpha:1.0f]*/;
}

- (UIColor *)backgroundColor {
    return [UIColor colorWithRed: 208.0f/255.0f green: 210.0f/255.0f blue: 216.0f/255.0f alpha:1.0f];
}

- (UIColor *)baseTintColor {
    return nil;
}

- (UIColor *)accentTintColor {
    return nil;
}

- (UIColor *)tableSectionHeaderTextColor {
    return [UIColor colorWithRed: 76.0f/255.0f green: 86.0f/255.0f blue: 108.0f/255.0f alpha:1.0f];
}

- (UIColor *)tableFooterTextColor {
    return [UIColor colorWithRed: 76.0f/255.0f green: 86.0f/255.0f blue: 108.0f/255.0f alpha:1.0];
}


- (UIColor *)selectedCellLabelColor {
    return [UIColor colorWithRed:0.318f green:0.4f blue:0.569f alpha:1.0f];
}

- (UIColor *)cellDetailLabelTextColor {
    return [UIColor colorWithRed:0.22f green:0.33f blue:0.53f alpha:1.0f];
}

- (UIColor *)cellLabelTextColor {
    return [UIColor darkTextColor];
}

- (UIColor *)cellBackgroundColor {
    return nil;
}

- (UIColor *)alternateCellBackgroundColor {
    return [UIColor colorWithWhite:0.7 alpha:0.1];
}

- (UIColor *)groupedCellBackgroundColor {
    return [UIColor colorWithRed: 247.0f/255.0f green: 247.0f/255.0f blue: 247.0f/255.0f alpha:1.0f];
}

- (UIColor *)groupedCellAlternateBackgroundColor {
    return [UIColor colorWithWhite:1.0 alpha:1.0];
}

- (UIColor *)informationViewBackgroundColor {
    return [UIColor whiteColor];
}

- (UIColor *)informationViewTextColor {
    return [UIColor blackColor];
}

- (UIColor *)informationSectionBackgroundColor {
    return [UIColor colorWithRed: 224.0/255.0 green: 227.0/255.0 blue: 232.0/255.0 alpha:1.0];
}

- (UIColor *)informationSectionTextColor {
    return [UIColor grayColor];
}

- (UIColor *)refreshLabelTextColor {
    return [UIColor darkGrayColor];
}

- (UIColor *)validationErrorColor {
   return [UIColor redColor];
}

- (UIColor *)validationWarningColor {
    return [UIColor blueColor];
}

- (UIColor *)validationValidColor {
    return [UIColor greenColor];
}

- (UIColor *)errorColor {
   return [UIColor redColor];
}

- (UIColor *)warningColor {
    return [UIColor blueColor];
}

- (UIColor *)validColor {
    return [UIColor greenColor];
}

- (UIColor *)textColorForServerMenuSelected:(BOOL)selected {
    return (selected) ? [UIColor colorWithHex:0x2D3030] : [UIColor whiteColor];
}

- (UIColor *)sortViewBackgroundColor {
    return [UIColor lightGrayColor];
}

- (UIFont *)fontOfSize:(CGFloat)size {
    if (size == 0) {
        size = [UIFont labelFontSize];
    }
    return [UIFont systemFontOfSize:size];
}

- (UIFont *)boldFontOfSize:(CGFloat)size {
    if (size == 0) {
        size = [UIFont labelFontSize];
    }
    return [UIFont boldSystemFontOfSize:size];
}

- (UIFont *)toolBarFont {
    return [[UTThemeManager sharedTheme]fontOfSize:14.0f];
}

- (UIColor *)toolBarTextColor {
    return (Common.isIPad) ? [UIColor blackColor] : [UIColor whiteColor];
}

- (CGSize)shadowOffset {
    return CGSizeMake(0.0f, 1.0f);
}

- (UIImage *)navigationBackgroundForBarMetrics:(UIBarMetrics)metrics {
    UIEdgeInsets insets = UIEdgeInsetsMake(2.0f, 8.0f, 2.0f, 8.0f);
    return [[UIImage imageNamed:@"menu_bar_top_bg" ] resizableImageWithCapInsets:insets];
}

- (UIImage *)barButtonBackgroundForState:(UIControlState)state style:(UIBarButtonItemStyle)style barMetrics:(UIBarMetrics)barMetrics {
    return nil;
}

- (UIImage *)backBackgroundForState:(UIControlState)state barMetrics:(UIBarMetrics)barMetrics {
    return nil;
}

- (UIImage *)toolbarBackgroundForBarMetrics:(UIBarMetrics)metrics {
    UIEdgeInsets insets = UIEdgeInsetsMake(2.0f, 8.0f, 2.0f, 8.0f);
    return [[UIImage imageNamed:@"menu_bar_bottom_bg" ] resizableImageWithCapInsets:insets];
}

- (UIImage *)tableBackground {
    return nil;
}

- (UIImage *)buttonBackgroundForState:(UIControlState)state {
    return nil;
}

- (UIImage *)backgroundImageForServerMenuSelected:(BOOL)selected {
    
    NSString *name = @"server_menu_cell_bg";
    
    if (selected) {
        name = [name stringByAppendingString:@"_selected"];
    }
    
    return [UIImage imageNamed:name];
}

- (UIImage *)sortImageForDirection:(SortDirection)sortDirection {
    if (sortDirection == SortDirectionAscending) {
        return [UIImage imageNamed:@"up"];
    } else {
        return [UIImage imageNamed:@"down"];
    }
}

- (UIImageView *)backgroundImageViewForServerMenu {
    return [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"rack"]];
}

- (UIImage *)statusImageForStatus:(NSUInteger)status {
    return [UIImage imageNamed:[NSString stringWithFormat:@"status_icon_%d", status]];
}

- (UIImage *)serverStatusImageForStatus:(NSUInteger)status {
    return [UIImage imageNamed:[NSString stringWithFormat:@"server_menu_status_icon_%d", status]];
}

- (UIImage *)toolbarSettingsImage {
    return [UIImage imageNamed:@"settings_toolbar"];
}

@end
