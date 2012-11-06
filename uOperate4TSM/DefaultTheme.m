//
//  DefaultTheme.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "DefaultTheme.h"

@implementation DefaultTheme

#pragma mark - colors
- (UIColor *)highlightColor {
    return [UIColor colorWithHex:0x51B7DB];
}

- (UIColor *)shadowColor {
    return [UIColor colorWithWhite:0.9f alpha:1.0f];
}

- (UIColor *)lightShadowColor {
    return [UIColor whiteColor];
}

- (UIColor *)baseTintColor {
    return [UIColor colorWithHex:0x626969];
}

- (UIColor *)switchOnTintColor {
    return [UIColor colorWithHex:0x51B7DB];
}

- (UIColor *)tableSectionHeaderTextColor {
    // original apple color
    //return [UIColor colorWithRed: 76.0f/255.0f green: 86.0f/255.0f blue: 108.0f/255.0f alpha:1.0f];
    return [UIColor whiteColor];
}

- (UIColor *)tableFooterTextColor {
    // original apple color
//    return [UIColor colorWithRed: 76.0f/255.0f green: 86.0f/255.0f blue: 108.0f/255.0f alpha:1.0];
    return [UIColor whiteColor];
}

- (UIColor *)selectedCellLabelTextColor {
    // original apple color
    //[UIColor colorWithRed:0.318f green:0.4f blue:0.569f alpha:1.0f];
    return [UIColor colorWithHex:0xE3C4040];
}

- (UIColor *)selectedCellBackgroundColor {
    return [UIColor colorWithHex:0xEBEBEB];
}

- (UIColor *)cellDetailLabelTextColor {
// original apple color
//  return [UIColor colorWithRed:0.22f green:0.33f blue:0.53f alpha:1.0f];
    return [UIColor whiteColor];
}

- (UIColor *)cellLabelTextColor {
    return [UIColor whiteColor];
}

- (UIColor *)cellBackgroundColor {
    return [UIColor colorWithHex:0x626969];
}

- (UIColor *)alternateCellBackgroundColor {
   return [UIColor colorWithHex:0x838787];
}

- (UIColor *)cellBorderColor {
    return  [UIColor blackColor];
}

- (UIColor *)groupedCellBackgroundColor {
    // original apple color (?) return [UIColor colorWithHex:0xF7F7F7]
    return [UIColor colorWithHex:0x626969];
}

- (UIColor *)groupedCellAlternateBackgroundColor {
    return [UIColor colorWithWhite:1.0 alpha:1.0];
}

- (UIColor *)textFieldTextColor {
    return [UIColor colorWithHex:0x626969];
}

- (UIColor *)textFieldBackgroundColor {
    return [UIColor whiteColor];
}

- (UIColor *)toolBarTextColor {
    return [UIColor whiteColor];
}

- (UIColor *)tableBackgroundColor {
    return [UIColor colorWithHex:0x3C4041];
}

- (UIColor *)validationErrorColor {
   return [UIColor redColor];
}

- (UIColor *)validationWarningColor {
    return [UIColor colorWithHex:0x69A2B1];
}

- (UIColor *)validationValidColor {
    return [UIColor greenColor];
}

- (UIColor *)errorColor {
   return [UIColor redColor];
}

- (UIColor *)warningColor {
    return [UIColor yellowColor];
}

- (UIColor *)validColor {
    return [UIColor greenColor];
}

- (UIColor *)backgroundColorForOperationsMenuCell {
    return [UIColor colorWithHex:0x656969];
}

- (UIColor *)textColorForOperationsMenuCell {
    return  [UIColor whiteColor];
}

- (UIColor *)borderColorForOperationsMenuCell {
    return  [UIColor blackColor];
}

- (UIColor *)backgroundColorForProcessLogContent {
    return [UIColor colorWithHex:0x656969];
}

- (UIColor *)backgroundColorForOperationItemCell {
    return [UIColor colorWithHex:0x747878];
}
- (UIColor *)alternateBackgroundColorForOperationItemCell {
    return [UIColor colorWithHex:0x838787];
}

- (UIColor *)backgroundColorButtonTable {
    return [UIColor colorWithHex:0x2E3232];
}

- (UIColor *)textColorForProcessLogHeadline {
    return  [UIColor whiteColor];
}

- (UIColor *)textColorForProcessLog {
    return  [UIColor whiteColor];
}

- (UIColor *)backgroundColorForInformationView {
    return [UIColor colorWithHex:0x757879];
}

- (UIColor *)textColorForInformationView {
    return [UIColor whiteColor];
}

- (UIColor *)backgroundColorForInformationSection {
    return [UIColor colorWithHex:0x454949];
}

- (UIColor *)textColorForInformationSection {
    return [UIColor whiteColor];
}

- (UIColor *)backgroundColorForVolRangeView {
    return [UIColor colorWithHex:0x626969];
}

- (UIColor *)textColorForVolRangeView {
    return [UIColor whiteColor];
}

- (UIColor *)textColorForRefreshLabel {
    return [UIColor whiteColor];
}

- (UIColor *)textColorForAlertView {
    return [UIColor whiteColor];
}

- (UIColor *)backgroundColorForAlertView {
    return [UIColor colorWithHex:0x454949]; //[UIColor colorWithHex:0x656969];
}

#pragma mark - fonts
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

#pragma mark - default shadow offset
- (CGSize)shadowOffset {
    return CGSizeMake(0.0f, 1.0f);
}

#pragma mark - images
- (UIImage *)navigationBackgroundForBarMetrics:(UIBarMetrics)metrics {
    return [UIImage imageNamed:@"bar_bg"] ;
}

- (UIImage *)toolbarBackgroundForBarMetrics:(UIBarMetrics)metrics {
    return [UIImage imageNamed:@"bar_bg"];
}

- (UIImage *)barButtonBackgroundForState:(UIControlState)state barMetrics:(UIBarMetrics)barMetrics {
    UIImage *resultImage = nil;
    NSString *buttonName = @"bar_btn";
    UIEdgeInsets insets = UIEdgeInsetsMake(2.0f, 10.0f, 2.0f, 10.0f);
    resultImage =  [[UIImage imageNamed:[self stateAwareImageName:buttonName forState:state]] resizableImageWithCapInsets:insets];    
    return resultImage;
    
}

- (UIImage *)backBarButtonBackgroundForState:(UIControlState)state barMetrics:(UIBarMetrics)barMetrics {
    UIImage *resultImage = nil;
    NSString *buttonName = @"bar_back_btn";
    UIEdgeInsets insets = UIEdgeInsetsMake(2.0f, 25.0f, 2.0f, 10.0f);
    resultImage =  [[UIImage imageNamed:[self stateAwareImageName:buttonName forState:state]] resizableImageWithCapInsets:insets];
    return resultImage;
}

- (UIImage *)popoverButtonBackgroundForState:(UIControlState)state {
    UIImage *resultImage = nil;
    NSString *buttonName = @"popover_btn";
    UIEdgeInsets insets = UIEdgeInsetsMake(2.0f, 10.0f, 2.0f, 10.0f);
    resultImage =  [[UIImage imageNamed:[self stateAwareImageName:buttonName forState:state]] resizableImageWithCapInsets:insets];
    return resultImage;
}

- (NSString *)stateAwareImageName:(NSString *)baseName forState:(UIControlState)state {
    NSString *result = nil;
    switch (state) {
        case UIControlStateNormal: {
            result = baseName;
            break;
        }
        case UIControlStateSelected: {
            result =  [baseName stringByAppendingString:@"_selected"];
            break;
        }
        case UIControlStateHighlighted: {
            result =  [baseName stringByAppendingString:@"_highlighted"];
            break;
        }
        case UIControlStateDisabled: {
            result =  [baseName stringByAppendingString:@"_disabled"];
            break;
        }
        default:
            break;
    }
    return result;
}

- (UIImage *)addBarButtonImageForState:(UIControlState)state {
    return [UIImage imageNamed:[self stateAwareImageName:@"btn_icon_+" forState:state]];
}

- (UIImage *)processLogBarButtonImageForState:(UIControlState)state {
    return [UIImage imageNamed:[self stateAwareImageName:@"btn_icon_log" forState:state]];
}

- (UIImage *)refreshBarButtonImageForState:(UIControlState)state {
    return [UIImage imageNamed:[self stateAwareImageName:@"btn_icon_refresh" forState:state]];
}

- (UIImage *)sortBarButtonImageForState:(UIControlState)state {
    return [UIImage imageNamed:[self stateAwareImageName:@"btn_icon_sort" forState:state]];
}

- (UIImage *)actionBarButtonImageForState:(UIControlState)state {
    return [UIImage imageNamed:[self stateAwareImageName:@"btn_icon_action" forState:state]];
}

- (UIImage *)settingsBarButtonImageForState:(UIControlState)state {
     return [UIImage imageNamed:[self stateAwareImageName:@"btn_icon_settings" forState:state]];   
}

- (UIImage *)processLogButtonImageForState:(UIControlState)state {
     return [UIImage imageNamed:[self stateAwareImageName:@"log_btn" forState:state]];
}

- (UIImage *)infoButtonImageForState:(UIControlState)state {
     return [UIImage imageNamed:[self stateAwareImageName:@"info_btn" forState:state]];
}

- (UIImage *)selectAllButtonImageForState:(UIControlState)state {
    return [UIImage imageNamed:[self stateAwareImageName:@"selectall_btn" forState:state]];
}

- (UIImage *)deselectAllButtonImageForState:(UIControlState)state {
    return [UIImage imageNamed:[self stateAwareImageName:@"deselectall_btn" forState:state]];
}

- (UIImage *)nextButtonImageForState:(UIControlState)state {
    return [UIImage imageNamed:[self stateAwareImageName:@"next_btn" forState:state]];
}

- (UIImage *)tableBackground {
    return nil;
}

- (UIImage *)buttonBackgroundForState:(UIControlState)state {
    return [UIImage imageNamed:[self stateAwareImageName:@"btn" forState:state]];
}

- (UIImage *)backgroundImageForServerMenuCellSelected:(BOOL)selected {
    NSString *name = @"server_menu_cell_bg";
    
    if (selected) {
        name = [name stringByAppendingString:@"_selected"];
    }
    
    return [UIImage imageNamed:name];
}

- (UIImage *)backgroundImageForServerMenuCellStructured {
    return [UIImage imageNamed:@"server_menu_cell_bg_structure_transparent"];
}

- (UIImage *)sortDirectionButtonImageForState:(UIControlState)state sortDirection:(SortDirection)sortDirection {
    NSString *baseName = @"btn_icon_sort";
    if (sortDirection == SortDirectionAscending) {
        baseName = [baseName stringByAppendingString:@"_ascending"];
    } else {
        baseName = [baseName stringByAppendingString:@"_descending"];
    }
    return [UIImage imageNamed:[self stateAwareImageName:baseName forState:state]];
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

- (UIImage *)tableDividerImage {
    UIEdgeInsets insets = UIEdgeInsetsMake(2.0f, 0.0f, 2.0f, 0.0f);
    return [[UIImage imageNamed:@"table_divider"] resizableImageWithCapInsets:insets];
}

- (UIImage *)segmentedControlDividerImageForLeftSegmentState:(UIControlState)leftState
                                           rightSegmentState:(UIControlState)rightState barMetrics:(UIBarMetrics)barMetrics {
    NSString *imageName = @"bar_btn_divider";
    UIEdgeInsets insets = UIEdgeInsetsMake(2.0f, 0.0f, 2.0f, 0.0f);
    
    // Image between two unselected segments.
    if (leftState == UIControlStateNormal && rightState == UIControlStateNormal) {
        
        // Image between segment selected on the left and unselected on the right.
    } else if (leftState == UIControlStateSelected && rightState == UIControlStateNormal) {
        
        // Image between segment selected on the right and unselected on the right.
    } else if (leftState == UIControlStateNormal && rightState == UIControlStateSelected) {
        
    }
    
    return [[UIImage imageNamed:imageName] resizableImageWithCapInsets:insets];
}

//- (UIImage *)segmentedControlBackgroundForState:(UIControlState)state barMetrics:(UIBarMetrics)barMetrics {
//    UIImage *resultImage = nil;
//    NSString *buttonName = @"segmentedControl";
//    // TODO: Insets, etc.!
//    UIEdgeInsets insets = UIEdgeInsetsMake(2.0f, 25.0f, 2.0f, 10.0f);
//    resultImage =  [[UIImage imageNamed:[self stateAwareImageName:buttonName forState:state]] resizableImageWithCapInsets:insets];
//    return resultImage;
//}

#pragma mark - image views
- (UIImageView *)backgroundImageViewForServerMenu {
    return [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"server_menu_bg"]];
}

- (UIImageView *)backgroundImageViewForSortView {
    return [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"bar_bg"]];
}

- (UIImageView *)contentBackgroundView {
    return [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"content_bg"]];    
}

- (UIImageView *)alertBackgroundImageView {
   UIImageView *imageView = [[UIImageView alloc] initWithImage:[[UIImage imageNamed:@"popover_border"] resizableImageWithCapInsets:UIEdgeInsetsMake(24.0f,24.0f,24.0f,24.0f)]];
    imageView.layer.shouldRasterize = YES;
    imageView.layer.masksToBounds = NO;
    imageView.layer.shadowColor = [UIColor blackColor].CGColor;
    imageView.layer.shadowOpacity = 0.8;
    imageView.layer.shadowRadius = 60.0;
    return imageView;
}
- (UIView *)styledCellBackgroundView {
    UIEdgeInsets insets = UIEdgeInsetsMake(2.0f, 0.0f, 2.0f, 0.0f);
    UIImage *bgImage =  [[UIImage imageNamed:@"cell_bg_10x10"] resizableImageWithCapInsets:insets];
    UIImageView *imageView = [[UIImageView alloc]initWithImage:bgImage];
    return imageView;
}

- (UIView *)simpleCellBackgroundView {
    UIView *bgView = [[UIView alloc] initWithFrame:CGRectNull];
    bgView.layer.borderColor = [self cellBorderColor].CGColor;
    bgView.layer.borderWidth = 0.5f;
    bgView.backgroundColor = [self cellBackgroundColor];
    return bgView;
}

- (UIView *)accessoryViewCheckMarkBig {
   return [[UIImageView alloc]initWithImage:[UIImage imageNamed:@"checkmark_big"]];
}

- (UIView *)accessoryViewCheckMarkSmall {
    // OK, this is weired! There is a Bug in the IOS6 Simulator.
    // The images are interchanged ^^
    // Just ignore the simulator an play it on the real device ;)
    return [[UIImageView alloc]initWithImage:[UIImage imageNamed:[self stateAwareImageName:@"checkmark_small" forState:UIControlStateNormal]] highlightedImage:[UIImage imageNamed:[self stateAwareImageName:@"checkmark_small" forState:UIControlStateHighlighted]]];
}

#pragma mark - text attributes
- (NSMutableDictionary *)navigationBarTitleTextAttributes {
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

    return navigationBarTitleTextAttributes;
}

- (NSMutableDictionary *)barButtonTitleTextAttributesForState:(UIControlState)state {
    NSMutableDictionary *textAttributes = [[NSMutableDictionary alloc] init];
    UIColor *textColor = nil;
    UIColor *shadowColor = nil;
    NSValue *shadowOffset = nil;
    
    switch (state) {
        case UIControlStateNormal: {
            textColor = [UIColor colorWithHex:0xffffff alpha:1.0f];
            shadowColor = [UIColor colorWithHex:0x000000 alpha:0.5f];
            shadowOffset = [NSValue valueWithUIOffset:UIOffsetMake(0.0f, -1.0f)];
            break;
        }
        case UIControlStateSelected: {
            // Selected
            // button text attributes only respected for UIControlStateNormal, UIControlStateHighlighted and UIControlStateDisabled
            textColor = [UIColor colorWithHex:0x3c4040 alpha:1.0f];
            shadowColor = [UIColor colorWithHex:0xffffff alpha:0.8f];
            shadowOffset = [NSValue valueWithUIOffset:UIOffsetMake(0.0f, 1.0f)];
            break;
        }
        case UIControlStateHighlighted: {
            textColor = [UIColor colorWithHex:0xffffff alpha:1.0f];
            shadowColor = [UIColor colorWithHex:0x000000 alpha:0.3f];
            shadowOffset = [NSValue valueWithUIOffset:UIOffsetMake(0.0f, -1.0f)];
            break;
        }
        case UIControlStateDisabled: {
            textColor = [UIColor colorWithHex:0x9d9f9f alpha:1.0f];
            shadowColor = [UIColor colorWithHex:0x000000 alpha:0.3f];
            shadowOffset = [NSValue valueWithUIOffset:UIOffsetMake(0.0f, -1.0f)];
            break;
        }
        default:
            break;
    }
    
    [textAttributes
     setValue:textColor forKey:UITextAttributeTextColor];
    [textAttributes
     setValue:shadowColor forKey:UITextAttributeTextShadowColor];
    [textAttributes
     setValue:shadowOffset forKey:UITextAttributeTextShadowOffset];
    
    return textAttributes;
}

- (NSMutableDictionary *)popoverButtonTextAttributesForState:(UIControlState)state {
    NSMutableDictionary *textAttributes = [[NSMutableDictionary alloc] init];
    UIColor *textColor = nil;
    UIColor *shadowColor = nil;
    NSValue *shadowOffset = nil;
    
    switch (state) {
        case UIControlStateNormal: {
            textColor = [UIColor colorWithHex:0xffffff alpha:1.0f];
            shadowColor = [UIColor colorWithHex:0x000000 alpha:0.5f];
            shadowOffset = [NSValue valueWithUIOffset:UIOffsetMake(0.0f, -1.0f)];
            break;
        }
        case UIControlStateSelected: {
            textColor = [UIColor colorWithHex:0x3c4040 alpha:1.0f];
            shadowColor = [UIColor colorWithHex:0xffffff alpha:0.8f];
            shadowOffset = [NSValue valueWithUIOffset:UIOffsetMake(0.0f, 1.0f)];
            break;
        }
        case UIControlStateHighlighted: {
            textColor = [UIColor colorWithHex:0xffffff alpha:1.0f];
            shadowColor = [UIColor colorWithHex:0x000000 alpha:0.3f];
            shadowOffset = [NSValue valueWithUIOffset:UIOffsetMake(0.0f, -1.0f)];
            break;
        }
        case UIControlStateDisabled: {
            textColor = [UIColor colorWithHex:0x9d9f9f alpha:1.0f];
            shadowColor = nil;
            shadowOffset = nil;
            break;
        }
        default:
            break;
    }
    
    [textAttributes
     setValue:textColor forKey:UITextAttributeTextColor];
    [textAttributes
     setValue:shadowColor forKey:UITextAttributeTextShadowColor];
    [textAttributes
     setValue:shadowOffset forKey:UITextAttributeTextShadowOffset];
    
    return textAttributes;
}

- (UILabel *)setColorsForServerMenuLabel:(UILabel *)label selected:(BOOL)selected {
    UIColor *textColor = (selected) ? [UIColor colorWithHex:0x2D3030] : [UIColor whiteColor];
    UIColor *shadowColor = (selected) ? [UIColor whiteColor] : [UIColor colorWithHex:0x000000 alpha:0.35f];
    CGSize shadowOffset = (selected) ? CGSizeMake(0.0f, 1.0f) : CGSizeMake(0.0f, -1.0f);
    
    label.textColor = textColor;
    label.shadowColor = shadowColor;
    label.shadowOffset = shadowOffset;
    
    return label;
}

#pragma mark - buttons
- (UIBarButtonItem *)settingsBarButtonWithTarget:(id)target action:(SEL)selector {
    UIImage *image = [self settingsBarButtonImageForState:UIControlStateNormal];
 	CGRect frame = CGRectMake(0, 0, image.size.width + 20.0f, 32);
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    button.frame = frame;
    [button addTarget:target action:selector forControlEvents:UIControlEventTouchUpInside];
    [button setImage:image forState:UIControlStateNormal];
    
    image = [self settingsBarButtonImageForState:UIControlStateSelected];
    [button setImage:image forState:UIControlStateSelected];
    
    image = [self settingsBarButtonImageForState:UIControlStateHighlighted];
    [button setImage:image forState:UIControlStateHighlighted];
    
    image = [self settingsBarButtonImageForState:UIControlStateDisabled];
    [button setImage:image forState:UIControlStateDisabled];
    
    UIBarButtonItem *barButton = [[UIBarButtonItem alloc] initWithCustomView:button];
    return barButton;
}

- (UIBarButtonItem *)actionBarButtonWithTarget:(id)target action:(SEL)selector {
    
    UIImage *image = [self actionBarButtonImageForState:UIControlStateNormal];
 	CGRect frame = CGRectMake(0, 0, image.size.width + 20.0f, 32);
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    button.frame = frame;
    [button addTarget:target action:selector forControlEvents:UIControlEventTouchUpInside];
    [button setImage:image forState:UIControlStateNormal];
    
    image = [self actionBarButtonImageForState:UIControlStateSelected];
    [button setImage:image forState:UIControlStateSelected];
    
    image = [self actionBarButtonImageForState:UIControlStateHighlighted];
    [button setImage:image forState:UIControlStateHighlighted];
    
    image = [self actionBarButtonImageForState:UIControlStateDisabled];
    [button setImage:image forState:UIControlStateDisabled];
    
    UIBarButtonItem *barButton = [[UIBarButtonItem alloc] initWithCustomView:button];
    return barButton;
}

- (UIButton *)setImagesForProcessLogButton:(UIButton *)button {
    UIImage *image = [self processLogButtonImageForState:UIControlStateNormal];
    [button setImage:image forState:UIControlStateNormal];
    
    image = [self processLogButtonImageForState:UIControlStateSelected];
    [button setImage:image forState:UIControlStateSelected];
    
    image = [self processLogButtonImageForState:UIControlStateHighlighted];
    [button setImage:image forState:UIControlStateHighlighted];
    
    image = [self processLogButtonImageForState:UIControlStateDisabled];
    [button setImage:image forState:UIControlStateDisabled];
    
    return button;
}

- (UIButton *)setImagesForInfoButton:(UIButton *)button {
    UIImage *image = [self infoButtonImageForState:UIControlStateNormal];
    [button setImage:image forState:UIControlStateNormal];
    
    image = [self infoButtonImageForState:UIControlStateSelected];
    [button setImage:image forState:UIControlStateSelected];
    
    image = [self infoButtonImageForState:UIControlStateHighlighted];
    [button setImage:image forState:UIControlStateHighlighted];
    
    image = [self infoButtonImageForState:UIControlStateDisabled];
    [button setImage:image forState:UIControlStateDisabled];
    
    return button;
}

- (UIButton *)setImagesForSelectAllButton:(UIButton *)button {
    UIImage *image = [self selectAllButtonImageForState:UIControlStateNormal];
    [button setImage:image forState:UIControlStateNormal];
    
    image = [self selectAllButtonImageForState:UIControlStateSelected];
    [button setImage:image forState:UIControlStateSelected];
    
    image = [self selectAllButtonImageForState:UIControlStateHighlighted];
    [button setImage:image forState:UIControlStateHighlighted];
    
    image = [self selectAllButtonImageForState:UIControlStateDisabled];
    [button setImage:image forState:UIControlStateDisabled];
    
    return button;
}

- (UIButton *)setImagesForDeselectAllButton:(UIButton *)button {
    UIImage *image = [self deselectAllButtonImageForState:UIControlStateNormal];
    [button setImage:image forState:UIControlStateNormal];
    
    image = [self deselectAllButtonImageForState:UIControlStateSelected];
    [button setImage:image forState:UIControlStateSelected];
    
    image = [self deselectAllButtonImageForState:UIControlStateHighlighted];
    [button setImage:image forState:UIControlStateHighlighted];
    
    image = [self deselectAllButtonImageForState:UIControlStateDisabled];
    [button setImage:image forState:UIControlStateDisabled];
    
    return button;
}

- (UIButton *)setImagesForNextButton:(UIButton *)button {
    UIImage *image = [self nextButtonImageForState:UIControlStateNormal];
    [button setImage:image forState:UIControlStateNormal];
    
    image = [self nextButtonImageForState:UIControlStateSelected];
    [button setImage:image forState:UIControlStateSelected];
    
    image = [self nextButtonImageForState:UIControlStateHighlighted];
    [button setImage:image forState:UIControlStateHighlighted];
    
    image = [self nextButtonImageForState:UIControlStateDisabled];
    [button setImage:image forState:UIControlStateDisabled];
    
    return button;
}

- (UIButton *)setColorsForButtonStates:(UIButton *)button {
    UIImage *image = [self buttonBackgroundForState:UIControlStateNormal];

    [button setBackgroundImage:image forState:UIControlStateNormal];
    [button setTitleColor:[UIColor colorWithHex:0x717474 alpha:1.0f] forState:UIControlStateNormal];
    
    image = [self buttonBackgroundForState:UIControlStateSelected];
    [button setBackgroundImage:image forState:UIControlStateSelected];
    [button setTitleColor:[UIColor whiteColor] forState:UIControlStateSelected];
    
    image = [self buttonBackgroundForState:UIControlStateHighlighted];
    [button setBackgroundImage:image forState:UIControlStateHighlighted];
    [button setTitleColor:[UIColor whiteColor] forState:UIControlStateHighlighted];
    
    image = [self buttonBackgroundForState:UIControlStateDisabled];
    [button setBackgroundImage:image forState:UIControlStateDisabled];
    [button setTitleColor:[UIColor colorWithHex:0x9d9f9f alpha:1.0f] forState:UIControlStateDisabled];
    
    return button;
}

@end
