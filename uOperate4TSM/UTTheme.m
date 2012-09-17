//
//  UTTheme.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "UTTheme.h"
#import "DefaultTheme.h"
#import "ServerMenuListViewController.h"

@implementation UTThemeManager

+ (id <UTTheme>)sharedTheme {
    static id <UTTheme> sharedTheme = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedTheme = [[DefaultTheme alloc] init];
    });
    
    return sharedTheme;
}

+ (void)customizeAppAppearance {
    id <UTTheme> theme = [self sharedTheme];
    
    UINavigationBar *navigationBarAppearance = [UINavigationBar appearance];
    [navigationBarAppearance setBackgroundImage:[theme navigationBackgroundForBarMetrics:UIBarMetricsDefault] forBarMetrics:UIBarMetricsDefault];
    
    NSMutableDictionary *navigationBarTitleTextAttributes = [[NSMutableDictionary alloc] init];

    UIColor *navigationBarTitleTextColor = [UIColor colorWithHex:0xffffff alpha:1.0f];
    UIColor *navigationBarTitleTextShadowColor = [UIColor colorWithHex:0x000000 alpha:0.35f];
    NSValue *navigationBarTitleTextShadowOffset = [NSValue valueWithUIOffset:UIOffsetMake(0.0f, -1.0f)];
    
    [navigationBarTitleTextAttributes
     setValue:navigationBarTitleTextColor forKey:UITextAttributeTextColor];
    [navigationBarTitleTextAttributes
     setValue:navigationBarTitleTextShadowColor forKey:UITextAttributeTextShadowColor];
    [navigationBarTitleTextAttributes
     setValue:navigationBarTitleTextShadowOffset forKey:UITextAttributeTextShadowOffset];
    
    [navigationBarAppearance setTitleTextAttributes:navigationBarTitleTextAttributes];
    
    UIToolbar *toolbarAppearance = [UIToolbar appearance];
    [toolbarAppearance setBackgroundImage:[theme toolbarBackgroundForBarMetrics:UIBarMetricsDefault] forToolbarPosition:UIToolbarPositionBottom barMetrics:UIBarMetricsDefault];
//    [toolbarAppearance setBackgroundImage:[theme toolbarBackgroundForBarMetrics:UIBarMetricsLandscapePhone] forToolbarPosition:UIToolbarPositionAny barMetrics:UIBarMetricsLandscapePhone];
    
    //
    // BarButton
    //
    UIBarButtonItem *barButtonItemAppearance = [UIBarButtonItem appearance];
    NSString *standardButtonName = @"standard_btn";
    NSString *standardBackButtonName = @"standard_back_btn";
    UIEdgeInsets defaultBarButtonInsets = UIEdgeInsetsMake(2.0f, 10.0f, 2.0f, 10.0f);
    UIEdgeInsets defaultBackBarButtonInsets = UIEdgeInsetsMake(2.0f, 40.0f, 2.0f, 10.0f);
    
    [barButtonItemAppearance
        setBackgroundImage:[[UIImage imageNamed:standardButtonName]
                             resizableImageWithCapInsets:defaultBarButtonInsets]
     forState:UIControlStateNormal barMetrics:UIBarMetricsDefault];
    [barButtonItemAppearance
     setBackButtonBackgroundImage:[[UIImage imageNamed:standardBackButtonName]
                         resizableImageWithCapInsets:defaultBackBarButtonInsets]
     forState:UIControlStateNormal barMetrics:UIBarMetricsDefault];
    
    [barButtonItemAppearance
     setBackgroundImage:[[UIImage imageNamed:[standardButtonName stringByAppendingString:@"_selected"]]
                         resizableImageWithCapInsets:defaultBarButtonInsets]
     forState:UIControlStateSelected barMetrics:UIBarMetricsDefault];
    [barButtonItemAppearance
     setBackButtonBackgroundImage:[[UIImage imageNamed:[standardBackButtonName stringByAppendingString:@"_selected"]]                                   resizableImageWithCapInsets:defaultBackBarButtonInsets]
     forState:UIControlStateSelected barMetrics:UIBarMetricsDefault];

    
    [barButtonItemAppearance
     setBackgroundImage:[[UIImage imageNamed:[standardButtonName stringByAppendingString:@"_highlighted"]]
                         resizableImageWithCapInsets:defaultBarButtonInsets]
     forState:UIControlStateHighlighted barMetrics:UIBarMetricsDefault];
    [barButtonItemAppearance
     setBackButtonBackgroundImage:[[UIImage imageNamed:[standardBackButtonName stringByAppendingString:@"_highlighted"]]                                   resizableImageWithCapInsets:defaultBackBarButtonInsets]
     forState:UIControlStateHighlighted barMetrics:UIBarMetricsDefault];

    
    [barButtonItemAppearance
     setBackgroundImage:[[UIImage imageNamed:[standardButtonName stringByAppendingString:@"_disabled"]]
                         resizableImageWithCapInsets:defaultBarButtonInsets]
     forState:UIControlStateDisabled barMetrics:UIBarMetricsDefault];
    [barButtonItemAppearance
     setBackButtonBackgroundImage:[[UIImage imageNamed:[standardBackButtonName stringByAppendingString:@"_disabled"]]                                   resizableImageWithCapInsets:defaultBackBarButtonInsets]
     forState:UIControlStateDisabled barMetrics:UIBarMetricsDefault];
    
    
    // Backbutton TODO: different images??
    [barButtonItemAppearance setBackButtonBackgroundImage:
     [[UIImage imageNamed:standardButtonName] resizableImageWithCapInsets:defaultBarButtonInsets]
                                                 forState:UIControlStateNormal
                                               barMetrics:UIBarMetricsDefault];
    
    [barButtonItemAppearance setBackButtonBackgroundImage:
     [[UIImage imageNamed:[standardButtonName stringByAppendingString:@"_highlighted"]]
                                                           resizableImageWithCapInsets:defaultBarButtonInsets]
                                                 forState:UIControlStateHighlighted barMetrics:UIBarMetricsDefault];
    
    // Text settings
    NSMutableDictionary *defaultBarButtonTitleTextAttributes = [[NSMutableDictionary alloc] init];
    // Default
    UIColor *defaultBarButtonTitleTextColor = [UIColor colorWithHex:0xffffff alpha:1.0f];
    UIColor *defaultBarButtonTitleTextShadowColor = [UIColor colorWithHex:0x000000 alpha:0.5f];
    NSValue *defaultBarButtonTitleTextShadowOffset = [NSValue valueWithUIOffset:UIOffsetMake(0.0f, -1.0f)];
    
    [defaultBarButtonTitleTextAttributes
     setValue:defaultBarButtonTitleTextColor forKey:UITextAttributeTextColor];
    [defaultBarButtonTitleTextAttributes
     setValue:defaultBarButtonTitleTextShadowColor forKey:UITextAttributeTextShadowColor];
    [defaultBarButtonTitleTextAttributes
     setValue:defaultBarButtonTitleTextShadowOffset forKey:UITextAttributeTextShadowOffset];
    [barButtonItemAppearance setTitleTextAttributes:defaultBarButtonTitleTextAttributes forState:UIControlStateNormal];

    // Selected
    // button text attributes only respected for UIControlStateNormal, UIControlStateHighlighted and UIControlStateDisabled
    
//    defaultBarButtonTitleTextAttributes = [[NSMutableDictionary alloc] init];
//    UIColor *defaultBarButtonTitleTextSelectedColor = [UIColor colorWithHex:0x3c4040 alpha:1.0f];
//    UIColor *defaultBarButtonTitleTextSelectedShadowColor = [UIColor colorWithHex:0xffffff alpha:0.8f];
//    NSValue *defaultBarButtonTitleTextSelectedShadowOffset = [NSValue valueWithUIOffset:UIOffsetMake(0.0f, 1.0f)];
//    
//    [defaultBarButtonTitleTextAttributes
//     setValue:defaultBarButtonTitleTextSelectedColor forKey:UITextAttributeTextColor];
//    [defaultBarButtonTitleTextAttributes
//     setValue:defaultBarButtonTitleTextSelectedShadowColor forKey:UITextAttributeTextShadowColor];
//    [defaultBarButtonTitleTextAttributes
//     setValue:defaultBarButtonTitleTextSelectedShadowOffset forKey:UITextAttributeTextShadowOffset];
//    [barButtonItemAppearance setTitleTextAttributes:defaultBarButtonTitleTextAttributes forState:UIControlStateSelected];
    
    // Highlighted
    defaultBarButtonTitleTextAttributes = [[NSMutableDictionary alloc] init];
    UIColor *defaultBarButtonTitleTextHighlightedColor = [UIColor colorWithHex:0xffffff alpha:1.0f];
    UIColor *defaultBarButtonTitleTextHighlightedShadowColor = [UIColor colorWithHex:0x000000 alpha:0.3f];
    NSValue *defaultBarButtonTitleTextHighlightedShadowOffset = [NSValue valueWithUIOffset:UIOffsetMake(0.0f, -1.0f)];
    
    [defaultBarButtonTitleTextAttributes
     setValue:defaultBarButtonTitleTextHighlightedColor forKey:UITextAttributeTextColor];
    [defaultBarButtonTitleTextAttributes
     setValue:defaultBarButtonTitleTextHighlightedShadowColor forKey:UITextAttributeTextShadowColor];
    [defaultBarButtonTitleTextAttributes
     setValue:defaultBarButtonTitleTextHighlightedShadowOffset forKey:UITextAttributeTextShadowOffset];
    [barButtonItemAppearance setTitleTextAttributes:defaultBarButtonTitleTextAttributes forState:UIControlStateHighlighted];
    
    // Disabled
    defaultBarButtonTitleTextAttributes = [[NSMutableDictionary alloc] init];
    UIColor *defaultBarButtonTitleTextDisabledColor = [UIColor colorWithHex:0x9d9f9f alpha:1.0f];
    UIColor *defaultBarButtonTitleTextDisabledShadowColor = [UIColor colorWithHex:0x000000 alpha:0.3f];
    NSValue *defaultBarButtonTitleTextDisabledShadowOffset = [NSValue valueWithUIOffset:UIOffsetMake(0.0f, -1.0f)];
    
    [defaultBarButtonTitleTextAttributes
     setValue:defaultBarButtonTitleTextDisabledColor forKey:UITextAttributeTextColor];
    [defaultBarButtonTitleTextAttributes
     setValue:defaultBarButtonTitleTextDisabledShadowColor forKey:UITextAttributeTextShadowColor];
    [defaultBarButtonTitleTextAttributes
     setValue:defaultBarButtonTitleTextDisabledShadowOffset forKey:UITextAttributeTextShadowOffset];
    [barButtonItemAppearance setTitleTextAttributes:defaultBarButtonTitleTextAttributes forState:UIControlStateDisabled];
    

    UISegmentedControl *segmentedControlAppearance = [UISegmentedControl appearance];
    segmentedControlAppearance.tintColor = [UIColor darkGrayColor];

    UISegmentedControl *segmentedNavDependendControlAppearance = [UISegmentedControl appearanceWhenContainedIn:[UINavigationBar class], nil];
    segmentedNavDependendControlAppearance.tintColor = nil;
    
    
    
    
//    UIColor *mainColor = [theme mainColor];
    
    // set base tint color for all controls
//    UIColor *baseTintColor = [theme baseTintColor];
//    if (baseTintColor) {
//        [navigationBarAppearance setTintColor:baseTintColor];
//    } else if (mainColor) {
//        // set main color for other controls
//    }
    
}

+ (void)customizeView:(UIView *)view {
    id <UTTheme> theme = [self sharedTheme];
    UIColor *backgroundColor = [theme backgroundColor];
    if (backgroundColor) {
        [view setBackgroundColor:backgroundColor];
    }
}

+ (void)customizeTableView:(UITableView *)tableView {
    id <UTTheme> theme = [self sharedTheme];
    UIImage *backgroundImage = [theme tableBackground];
    UIColor *backgroundColor = [theme backgroundColor];
    if (backgroundImage) {
        UIImageView *background = [[UIImageView alloc] initWithImage:backgroundImage];
        [tableView setBackgroundView:background];
    } else if (backgroundColor) {
        [tableView setBackgroundView:nil];
        [tableView setBackgroundColor:backgroundColor];
    }
}

+ (UIView *)tableView:(UITableView *)tableView viewForHeaderWithSectionTitle:(NSString *)sectionTitel  {
	id <UTTheme> theme = [self sharedTheme];
    UIView *headerView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, tableView.frame.size.width, 40.0f)];
	tableView.sectionHeaderHeight = headerView.frame.size.height;

    CGFloat leftLabelmargin = 20.0f;
    if (Common.isIPad) {
        leftLabelmargin = 40.0f;
    }

    UIFont *labelFont = [UIFont boldSystemFontOfSize: 17.0];
    CGSize labelSize = [sectionTitel sizeWithFont:labelFont];
    
	UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(leftLabelmargin, 5.0f, labelSize.width, labelSize.height)];
	label.text = sectionTitel; 
	label.font = labelFont;
	label.shadowColor =  [theme shadowColor];
  	label.shadowOffset = [theme shadowOffset];
	label.backgroundColor = [UIColor clearColor];
	label.textColor = [theme tableSectionHeaderTextColor];
    label.numberOfLines = 0;
    [label sizeToFit];
    label.tag = 150471;
    
	[headerView addSubview:label];
	return headerView;
}

+ (UIView *)backgroundViewForGroupedTableView:(UITableView *)tableView  {
    UIView *backgroundView = [[UIView alloc] initWithFrame:tableView.frame];
    backgroundView.backgroundColor = [UIColor whiteColor];
	return backgroundView;
}


@end
