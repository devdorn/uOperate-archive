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
    [navigationBarAppearance setTitleTextAttributes:[theme navigationBarTitleTextAttributes]];
    
    // Toolbar
    UIToolbar *toolbarAppearance = [UIToolbar appearance];
    [toolbarAppearance setBackgroundImage:[theme toolbarBackgroundForBarMetrics:UIBarMetricsDefault] forToolbarPosition:UIToolbarPositionBottom barMetrics:UIBarMetricsDefault];
    
    //
    // BarButton
    //
    UIBarButtonItem *barButtonItemAppearance = [UIBarButtonItem appearance];
    
    [barButtonItemAppearance
     setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateNormal barMetrics:UIBarMetricsDefault]
     forState:UIControlStateNormal barMetrics:UIBarMetricsDefault];
    [barButtonItemAppearance
     setBackButtonBackgroundImage:[theme backBarButtonBackgroundForState:UIControlStateNormal barMetrics:UIBarMetricsDefault]
     forState:UIControlStateNormal barMetrics:UIBarMetricsDefault];
    
    [barButtonItemAppearance
     setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateSelected barMetrics:UIBarMetricsDefault]
     forState:UIControlStateSelected barMetrics:UIBarMetricsDefault];
    [barButtonItemAppearance
     setBackButtonBackgroundImage:[theme backBarButtonBackgroundForState:UIControlStateSelected barMetrics:UIBarMetricsDefault]
     forState:UIControlStateSelected barMetrics:UIBarMetricsDefault];

    
    [barButtonItemAppearance
     setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateHighlighted barMetrics:UIBarMetricsDefault]
     forState:UIControlStateHighlighted barMetrics:UIBarMetricsDefault];
    [barButtonItemAppearance
     setBackButtonBackgroundImage:[theme backBarButtonBackgroundForState:UIControlStateHighlighted barMetrics:UIBarMetricsDefault]
     forState:UIControlStateHighlighted barMetrics:UIBarMetricsDefault];

    
    [barButtonItemAppearance
     setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateDisabled barMetrics:UIBarMetricsDefault]
     forState:UIControlStateDisabled barMetrics:UIBarMetricsDefault];
    [barButtonItemAppearance
     setBackButtonBackgroundImage:[theme backBarButtonBackgroundForState:UIControlStateDisabled barMetrics:UIBarMetricsDefault]
     forState:UIControlStateDisabled barMetrics:UIBarMetricsDefault];
    

    // Bar Button text settings
    [barButtonItemAppearance setTitleTextAttributes:[theme barButtonTitleTextAttributesForState:UIControlStateNormal] forState:UIControlStateNormal];
    [barButtonItemAppearance setTitleTextAttributes:[theme barButtonTitleTextAttributesForState:UIControlStateHighlighted] forState:UIControlStateHighlighted];
    [barButtonItemAppearance setTitleTextAttributes:[theme barButtonTitleTextAttributesForState:UIControlStateHighlighted] forState:UIControlStateDisabled];
    
    
    UIButton *buttonInBarButtonAppearance = [UIButton appearanceWhenContainedIn:[UIToolbar class], nil];
        
    [buttonInBarButtonAppearance
     setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateNormal barMetrics:UIBarMetricsDefault]
     forState:UIControlStateNormal];
    
    [buttonInBarButtonAppearance
     setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateSelected barMetrics:UIBarMetricsDefault]
     forState:UIControlStateSelected];
    
    [buttonInBarButtonAppearance
     setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateHighlighted barMetrics:UIBarMetricsDefault]
     forState:UIControlStateHighlighted];
    
    [buttonInBarButtonAppearance
     setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateDisabled barMetrics:UIBarMetricsDefault]
     forState:UIControlStateDisabled];
    
    // Segmented Control
    UISegmentedControl *segmentedNavDependendControlAppearance = [UISegmentedControl appearanceWhenContainedIn:[UINavigationBar class], nil];
    
    [segmentedNavDependendControlAppearance setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateNormal barMetrics:UIBarMetricsDefault] forState:UIControlStateNormal barMetrics:UIBarMetricsDefault];
    
    [segmentedNavDependendControlAppearance setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateSelected barMetrics:UIBarMetricsDefault] forState:UIControlStateSelected barMetrics:UIBarMetricsDefault];

    [segmentedNavDependendControlAppearance setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateHighlighted barMetrics:UIBarMetricsDefault] forState:UIControlStateHighlighted barMetrics:UIBarMetricsDefault];

    [segmentedNavDependendControlAppearance setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateDisabled barMetrics:UIBarMetricsDefault] forState:UIControlStateDisabled barMetrics:UIBarMetricsDefault];

    // Segmented Control Textsettings
    
    [segmentedNavDependendControlAppearance setTitleTextAttributes:[theme barButtonTitleTextAttributesForState:UIControlStateNormal] forState:UIControlStateNormal];
    [segmentedNavDependendControlAppearance setTitleTextAttributes:[theme barButtonTitleTextAttributesForState:UIControlStateSelected] forState:UIControlStateSelected];
    [segmentedNavDependendControlAppearance setTitleTextAttributes:[theme barButtonTitleTextAttributesForState:UIControlStateHighlighted] forState:UIControlStateHighlighted];
    [segmentedNavDependendControlAppearance setTitleTextAttributes:[theme barButtonTitleTextAttributesForState:UIControlStateHighlighted] forState:UIControlStateDisabled];
    
    // Image between two unselected segments.
    UIImage *deviderImage = [theme segmentedControlDividerImageForLeftSegmentState:UIControlStateNormal rightSegmentState:UIControlStateNormal barMetrics:UIBarMetricsDefault];
    [segmentedNavDependendControlAppearance setDividerImage:deviderImage forLeftSegmentState:UIControlStateNormal
                      rightSegmentState:UIControlStateNormal barMetrics:UIBarMetricsDefault];
    // Image between segment selected on the left and unselected on the right.
    deviderImage = [theme segmentedControlDividerImageForLeftSegmentState:UIControlStateSelected rightSegmentState:UIControlStateNormal barMetrics:UIBarMetricsDefault];
    [segmentedNavDependendControlAppearance setDividerImage:deviderImage forLeftSegmentState:UIControlStateSelected
                      rightSegmentState:UIControlStateNormal barMetrics:UIBarMetricsDefault];
    // Image between segment selected on the right and unselected on the right.
    deviderImage = [theme segmentedControlDividerImageForLeftSegmentState:UIControlStateNormal rightSegmentState:UIControlStateSelected barMetrics:UIBarMetricsDefault];
    [segmentedNavDependendControlAppearance setDividerImage:deviderImage forLeftSegmentState:UIControlStateNormal
                      rightSegmentState:UIControlStateSelected barMetrics:UIBarMetricsDefault];
    
    
    // Default Segmented Control
    UISegmentedControl *segmentedControlAppearance = [UISegmentedControl appearance];
//    segmentedControlAppearance.tintColor =
    [segmentedControlAppearance setTitleTextAttributes:[theme barButtonTitleTextAttributesForState:UIControlStateNormal] forState:UIControlStateNormal];
    [segmentedControlAppearance setTitleTextAttributes:[theme barButtonTitleTextAttributesForState:UIControlStateSelected] forState:UIControlStateSelected];
    [segmentedControlAppearance setTitleTextAttributes:[theme barButtonTitleTextAttributesForState:UIControlStateHighlighted] forState:UIControlStateHighlighted];
    [segmentedControlAppearance setTitleTextAttributes:[theme barButtonTitleTextAttributesForState:UIControlStateHighlighted] forState:UIControlStateDisabled];

    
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

+ (UIBarButtonItem *)UIBarButtonItemWithImage:(UIImage *)image forState:(UIControlState)state target:(id)target action:(SEL)selector {
 	id <UTTheme> theme = [self sharedTheme];
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    [button setBackgroundImage:[theme barButtonBackgroundForState:state barMetrics:UIBarMetricsDefault] forState:state];
    
    button.frame = CGRectMake(0, 0, image.size.width + 20.0f, 32);
    button.showsTouchWhenHighlighted = YES;
    [button addTarget:target action:selector forControlEvents:UIControlEventTouchUpInside];
    [button setImage:image forState:state];
    
    UIBarButtonItem *barButton = [[UIBarButtonItem alloc] initWithCustomView:button];
    return barButton;
}

@end
