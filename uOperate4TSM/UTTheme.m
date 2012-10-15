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
#import "SortView.h"
#import "ButtonTableViewController.h"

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

    //
    // Navigationbar
    //
    UINavigationBar *navigationBarAppearance = [UINavigationBar appearance];
    [navigationBarAppearance setBackgroundImage:[theme navigationBackgroundForBarMetrics:UIBarMetricsDefault] forBarMetrics:UIBarMetricsDefault];
    [navigationBarAppearance setTitleTextAttributes:[theme navigationBarTitleTextAttributes]];
    
    //
    // Toolbar
    //
    UIToolbar *toolbarAppearance = [UIToolbar appearance];
    [toolbarAppearance setBackgroundImage:[theme toolbarBackgroundForBarMetrics:UIBarMetricsDefault] forToolbarPosition:UIToolbarPositionBottom barMetrics:UIBarMetricsDefault];
    
    //
    // Searchbar
    //
    UISearchBar *searchbarAppearance = [UISearchBar appearance];
    searchbarAppearance.tintColor = [theme baseTintColor];
    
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
    [barButtonItemAppearance setTitleTextAttributes:[theme barButtonTitleTextAttributesForState:UIControlStateDisabled] forState:UIControlStateDisabled];
    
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
    
    //
    // SortView
    //
    UIButton *buttonInSortViewAppearance = [UIButton appearanceWhenContainedIn:[SortView class], nil];
    [buttonInSortViewAppearance
     setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateNormal barMetrics:UIBarMetricsDefault]
     forState:UIControlStateNormal];
    
    [buttonInSortViewAppearance
     setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateSelected barMetrics:UIBarMetricsDefault]
     forState:UIControlStateSelected];
    
    [buttonInSortViewAppearance
     setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateHighlighted barMetrics:UIBarMetricsDefault]
     forState:UIControlStateHighlighted];
    
    [buttonInSortViewAppearance
     setBackgroundImage:[theme barButtonBackgroundForState:UIControlStateDisabled barMetrics:UIBarMetricsDefault]
     forState:UIControlStateDisabled];
    
    // SortView Buttons Textsettings
    NSDictionary *sortViewButtonTextAttributes = [theme barButtonTitleTextAttributesForState:UIControlStateNormal];
    buttonInSortViewAppearance.titleLabel.shadowOffset = [[sortViewButtonTextAttributes objectForKey:UITextAttributeTextShadowOffset] CGSizeValue];
    
    [buttonInSortViewAppearance setTitleColor:[sortViewButtonTextAttributes objectForKey:UITextAttributeTextColor] forState:UIControlStateNormal];
    [buttonInSortViewAppearance setTitleShadowColor:[sortViewButtonTextAttributes objectForKey:UITextAttributeTextShadowColor] forState:UIControlStateNormal];
    
    sortViewButtonTextAttributes = [theme barButtonTitleTextAttributesForState:UIControlStateSelected];
    [buttonInSortViewAppearance setTitleColor:[sortViewButtonTextAttributes objectForKey:UITextAttributeTextColor] forState:UIControlStateSelected];
    [buttonInSortViewAppearance setTitleShadowColor:[sortViewButtonTextAttributes objectForKey:UITextAttributeTextShadowColor] forState:UIControlStateSelected];

    sortViewButtonTextAttributes = [theme barButtonTitleTextAttributesForState:UIControlStateHighlighted];
    [buttonInSortViewAppearance setTitleColor:[sortViewButtonTextAttributes objectForKey:UITextAttributeTextColor] forState:UIControlStateHighlighted];
    [buttonInSortViewAppearance setTitleShadowColor:[sortViewButtonTextAttributes objectForKey:UITextAttributeTextShadowColor] forState:UIControlStateHighlighted];

    sortViewButtonTextAttributes = [theme barButtonTitleTextAttributesForState:UIControlStateDisabled];
    [buttonInSortViewAppearance setTitleColor:[sortViewButtonTextAttributes objectForKey:UITextAttributeTextColor] forState:UIControlStateDisabled];
    [buttonInSortViewAppearance setTitleShadowColor:[sortViewButtonTextAttributes objectForKey:UITextAttributeTextShadowColor] forState:UIControlStateDisabled];
    
    //
    // Buttons in ButtonTableViewController
    //
    UIButton *buttonInButtonTableViewAppearance = [UIButton appearanceWhenContainedIn:[UITableViewCell class], [ButtonTableViewController class], nil];

    [buttonInButtonTableViewAppearance
     setBackgroundImage:[theme popoverButtonBackgroundForState:UIControlStateNormal]
     forState:UIControlStateNormal];
    
    [buttonInButtonTableViewAppearance
     setBackgroundImage:[theme popoverButtonBackgroundForState:UIControlStateSelected]
     forState:UIControlStateSelected];
    
    [buttonInButtonTableViewAppearance
     setBackgroundImage:[theme popoverButtonBackgroundForState:UIControlStateHighlighted]
     forState:UIControlStateHighlighted];
    
    [buttonInButtonTableViewAppearance
     setBackgroundImage:[theme popoverButtonBackgroundForState:UIControlStateDisabled]
     forState:UIControlStateDisabled];
    
    // Textsettings
    NSDictionary *buttonTableButtonTextAttributes = [theme popoverButtonTextAttributesForState:UIControlStateNormal];
    buttonInButtonTableViewAppearance.titleLabel.shadowOffset = [[buttonTableButtonTextAttributes objectForKey:UITextAttributeTextShadowOffset] CGSizeValue];

    [buttonInButtonTableViewAppearance setTitleColor:[buttonTableButtonTextAttributes objectForKey:UITextAttributeTextColor] forState:UIControlStateNormal];
    [buttonInButtonTableViewAppearance setTitleShadowColor:[buttonTableButtonTextAttributes objectForKey:UITextAttributeTextShadowColor] forState:UIControlStateNormal];
    
    buttonTableButtonTextAttributes = [theme popoverButtonTextAttributesForState:UIControlStateSelected];
    [buttonInButtonTableViewAppearance setTitleColor:[buttonTableButtonTextAttributes objectForKey:UITextAttributeTextColor] forState:UIControlStateSelected];
    [buttonInButtonTableViewAppearance setTitleShadowColor:[buttonTableButtonTextAttributes objectForKey:UITextAttributeTextShadowColor] forState:UIControlStateSelected];
    
    buttonTableButtonTextAttributes = [theme popoverButtonTextAttributesForState:UIControlStateHighlighted];
    [buttonInButtonTableViewAppearance setTitleColor:[buttonTableButtonTextAttributes objectForKey:UITextAttributeTextColor] forState:UIControlStateHighlighted];
    [buttonInButtonTableViewAppearance setTitleShadowColor:[buttonTableButtonTextAttributes objectForKey:UITextAttributeTextShadowColor] forState:UIControlStateHighlighted];
    
    buttonTableButtonTextAttributes = [theme popoverButtonTextAttributesForState:UIControlStateDisabled];
    [buttonInButtonTableViewAppearance setTitleColor:[buttonTableButtonTextAttributes objectForKey:UITextAttributeTextColor] forState:UIControlStateDisabled];
    [buttonInButtonTableViewAppearance setTitleShadowColor:[buttonTableButtonTextAttributes objectForKey:UITextAttributeTextShadowColor] forState:UIControlStateDisabled];
    
    //
    // Segmented Control
    //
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
    
    
    //
    // Default Segmented Control
    //
    UISegmentedControl *segmentedControlAppearance = [UISegmentedControl appearance];
    segmentedControlAppearance.tintColor = [theme baseTintColor];
   
    //
    // Textfield
    //
    // attention, searhcbar has a textfiled to and is tinted, so be careful, when changing the containment here
    UITextField *textFieldAppearance = [UITextField appearanceWhenContainedIn:[UITableViewCell class], nil];
    textFieldAppearance.backgroundColor = [theme textFieldBackgroundColor];
    textFieldAppearance.textColor = [theme textFieldTextColor];
}


//+ (void)customizeView:(UIView *)view {
//    id <UTTheme> theme = [self sharedTheme];
//    UIColor *backgroundColor = [theme backgroundColor];
//    if (backgroundColor) {
//        [view setBackgroundColor:backgroundColor];
//    }
//}

//+ (void)customizeTableView:(UITableView *)tableView {
//    id <UTTheme> theme = [self sharedTheme];
//    UIImage *backgroundImage = [theme tableBackground];
//    UIColor *backgroundColor = [theme backgroundColor];
//    if (backgroundImage) {
//        UIImageView *background = [[UIImageView alloc] initWithImage:backgroundImage];
//        [tableView setBackgroundView:background];
//    } else if (backgroundColor) {
//        [tableView setBackgroundView:nil];
//        [tableView setBackgroundColor:backgroundColor];
//    }
//}

+ (UIView *)tableView:(UITableView *)tableView viewForHeaderWithSectionTitle:(NSString *)sectionTitel  {
    
    if (!sectionTitel) {
        return nil;
    }
    
	id <UTTheme> theme = [self sharedTheme];
    UIView *headerView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, tableView.frame.size.width, 40.0f)];
	tableView.sectionHeaderHeight = headerView.frame.size.height;

    CGFloat leftLabelmargin = 20.0f;
    if (Common.isIPad) {
        leftLabelmargin = 40.0f;
    }

    UIFont *labelFont = [theme boldFontOfSize: 17.0];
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

+ (UIView *)tableView:(UITableView *)tableView viewForFooterWithText:(NSString *)footerText {

    if (!footerText) {
        return nil;
    }
    
    id <UTTheme> theme = [self sharedTheme];
    UIView *footerView = [[UIView alloc] initWithFrame:CGRectMake(DEFAULT_MARGIN_TOP, 0, tableView.frame.size.width, DEFAULT_MARGIN_TOP + DEFAULT_MARGIN_BOTTOM)];
    
	tableView.sectionFooterHeight = footerView.frame.size.height;

    CGFloat leftLabelmargin = 20.0f;
    if (Common.isIPad) {
        leftLabelmargin = 40.0f;
    }
    
    UIFont *labelFont = [[UTThemeManager sharedTheme]fontOfSize:14.0f];
    //CGSize labelSize = [footerText sizeWithFont:labelFont];
    
	UILabel *label =[[UILabel alloc] initWithFrame:CGRectMake(leftLabelmargin, 0, footerView.frame.size.width - 2 * leftLabelmargin, 50.0f)];
	label.text = footerText;
	label.font = labelFont;
//	label.shadowColor =  [theme shadowColor];
//  	label.shadowOffset = [theme shadowOffset];
	label.backgroundColor = [UIColor clearColor];
	label.textColor = [theme tableFooterTextColor];
    label.textAlignment = UITextAlignmentCenter;
    label.numberOfLines = 0;
    label.lineBreakMode = UILineBreakModeWordWrap;
    [label sizeToFit];
    
    [footerView addSubview:label];
	return footerView;

}

+ (UIView *)backgroundViewForGroupedTableView:(UITableView *)tableView  {
    UIView *backgroundView = [[UIView alloc] initWithFrame:tableView.frame];
    backgroundView.backgroundColor = [UIColor whiteColor];
	return backgroundView;
}

+ (UIButton *)barButtonWithTitle:(NSString *)title forState:(UIControlState)state target:(id)target action:(SEL)selector frame:(CGRect)frame {
    id <UTTheme> theme = [self sharedTheme];
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    [button setBackgroundImage:[theme barButtonBackgroundForState:state barMetrics:UIBarMetricsDefault] forState:state];
    
    button.frame = frame;
//    button.showsTouchWhenHighlighted = YES;
    [button addTarget:target action:selector forControlEvents:UIControlEventTouchUpInside];
    if (title) {
        [button setTitle:title forState:state];
        button.titleLabel.font = [theme boldFontOfSize:12.0f];
    }
    return button;
}

+ (UIButton *)barButtonWithImage:(UIImage *)image forState:(UIControlState)state target:(id)target action:(SEL)selector frame:(CGRect)frame {
    UIButton *button = [UTThemeManager barButtonWithTitle:nil forState:state target:target action:selector frame:frame];
    [button setImage:image forState:state];
    return button;
}

+ (UIBarButtonItem *)UIBarButtonItemWithImage:(UIImage *)image forState:(UIControlState)state target:(id)target action:(SEL)selector frame:(CGRect)frame {
    UIButton *button = [UTThemeManager barButtonWithImage:image forState:state target:target action:selector frame:frame];
    UIBarButtonItem *barButton = [[UIBarButtonItem alloc] initWithCustomView:button];
    return barButton;
}

+ (UIBarButtonItem *)UIBarButtonItemWithImage:(UIImage *)image forState:(UIControlState)state target:(id)target action:(SEL)selector {
 	CGRect frame = CGRectMake(0, 0, image.size.width + 20.0f, 32);
    return [UTThemeManager UIBarButtonItemWithImage:image forState:state target:target action:selector frame:frame];
}


@end
