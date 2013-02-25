//
//  UTTheme.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import "UIColor+Hex.h"

@protocol UTTheme <NSObject>

- (UIColor *)highlightColor;
- (UIColor *)shadowColor;
- (UIColor *)lightShadowColor;
- (UIColor *)baseTintColor;
- (UIColor *)switchOnTintColor;

- (UIColor *)tableSectionHeaderTextColor;
- (UIColor *)tableFooterTextColor;
- (UIColor *)tableBackgroundColor;
- (UIColor *)selectedCellLabelTextColor;
- (UIColor *)selectedCellBackgroundColor;
- (UIColor *)cellDetailLabelTextColor;
- (UIColor *)cellLabelTextColor;
- (UIColor *)cellBackgroundColor;
- (UIColor *)textFieldTextColor;
- (UIColor *)textFieldBackgroundColor;

- (UIColor *)alternateCellBackgroundColor;
- (UIColor *)cellBorderColor;

- (UIColor *)groupedCellBackgroundColor;
- (UIColor *)groupedCellAlternateBackgroundColor;

- (UIColor *)toolBarTextColor;

- (UIColor *)validationValidColor;
- (UIColor *)validationWarningColor;
- (UIColor *)validationErrorColor;
- (UIColor *)validColor;
- (UIColor *)warningColor;
- (UIColor *)errorColor;

- (UIColor *)backgroundColorForOperationsMenuCell;
- (UIColor *)textColorForOperationsMenuCell;
- (UIColor *)borderColorForOperationsMenuCell;

- (UIColor *)backgroundColorButtonTable;

- (UIColor *)textColorForProcessLogHeadline;
- (UIColor *)textColorForProcessLog;
- (UIColor *)backgroundColorForProcessLogContent;
- (UIColor *)backgroundColorForOperationItemCell;
- (UIColor *)alternateBackgroundColorForOperationItemCell;

- (UIColor *)backgroundColorForInformationView;
- (UIColor *)textColorForInformationView;

- (UIColor *)backgroundColorForInformationSection;
- (UIColor *)textColorForInformationSection;
- (UIColor *)textColorForRefreshLabel;

- (UIColor *)backgroundColorForVolRangeView;
- (UIColor *)textColorForVolRangeView;
- (UIColor *)textColorForAlertView;
- (UIColor *)backgroundColorForAlertView;

- (UIFont *)toolBarFont;

- (UIFont *)fontOfSize:(CGFloat)size;
- (UIFont *)boldFontOfSize:(CGFloat)size;

- (CGSize)shadowOffset;

- (UIImage *)navigationBackgroundForBarMetrics:(UIBarMetrics)metrics;

- (UIImage *)barButtonBackgroundForState:(UIControlState)state barMetrics:(UIBarMetrics)barMetrics;

- (UIImage *)backBarButtonBackgroundForState:(UIControlState)state barMetrics:(UIBarMetrics)barMetrics;
- (UIImage *)popoverButtonBackgroundForState:(UIControlState)state;

- (UIImage *)toolbarBackgroundForBarMetrics:(UIBarMetrics)metrics;

- (UIImage *)addBarButtonImageForState:(UIControlState)state;
- (UIImage *)processLogBarButtonImageForState:(UIControlState)state;
- (UIImage *)refreshBarButtonImageForState:(UIControlState)state;
- (UIImage *)sortBarButtonImageForState:(UIControlState)state;
- (UIImage *)sortDirectionButtonImageForState:(UIControlState)state sortDirection:(SortDirection)sortDirection;
- (UIImage *)filterBarButtonImageForState:(UIControlState)state;
- (UIImage *)actionBarButtonImageForState:(UIControlState)state;
- (UIImage *)settingsBarButtonImageForState:(UIControlState)state;
- (UIImage *)processLogButtonImageForState:(UIControlState)state;
- (UIImage *)infoButtonImageForState:(UIControlState)state;
- (UIImage *)selectAllButtonImageForState:(UIControlState)state;
- (UIImage *)deselectAllButtonImageForState:(UIControlState)state;
- (UIImage *)nextButtonImageForState:(UIControlState)state;

- (UIImage *)segmentedControlDividerImageForLeftSegmentState:(UIControlState)leftState
                                           rightSegmentState:(UIControlState)rightState barMetrics:(UIBarMetrics)barMetrics;

- (UIImage *)backgroundImageForServerMenuCellSelected:(BOOL)selected;
- (UIImage *)backgroundImageForServerMenuCellStructured;

- (UIImage *)statusImageForStatus:(NSUInteger)status;
- (UIImage *)serverStatusImageForStatus:(NSUInteger)status;

- (UIImage *)toolbarSettingsImage;
- (UIImage *)tableDividerImage;

- (UIImageView *)backgroundImageViewForServerMenu;
- (UIImageView *)backgroundImageViewForSortView;
- (UIImageView *)contentBackgroundView;
- (UIImageView *)alertBackgroundImageView;

- (UIView *)styledCellBackgroundView;
- (UIView *)simpleCellBackgroundView;
- (UIView *)accessoryViewCheckMarkBig;
- (UIView *)accessoryViewCheckMarkSmall;

- (NSMutableDictionary *)navigationBarTitleTextAttributes;
- (NSMutableDictionary *)barButtonTitleTextAttributesForState:(UIControlState)state;
- (NSMutableDictionary *)popoverButtonTextAttributesForState:(UIControlState)state;

- (UIBarButtonItem *)actionBarButtonWithTarget:(id)target action:(SEL)selector;
- (UIBarButtonItem *)settingsBarButtonWithTarget:(id)target action:(SEL)selector;

- (UIButton *)setImagesForInfoButton:(UIButton *)button;
- (UIButton *)setImagesForSelectAllButton:(UIButton *)button;
- (UIButton *)setImagesForDeselectAllButton:(UIButton *)button;
- (UIButton *)setImagesForNextButton:(UIButton *)button;

- (UIButton *)setColorsForButtonStates:(UIButton *)button;

- (UILabel *)setColorsForServerMenuLabel:(UILabel *)label selected:(BOOL)selected;

@end

@interface UTThemeManager : NSObject

+ (id <UTTheme>)sharedTheme;

+ (void)customizeAppAppearance;
+ (UIView *)tableView:(UITableView *)tableView viewForHeaderWithSectionTitle:(NSString *)sectionTitel;
+ (UIView *)tableView:(UITableView *)tableView viewForFooterWithText:(NSString *)footerText;
+ (UIBarButtonItem *)UIBarButtonItemWithImage:(UIImage *)image forState:(UIControlState)state target:(id)target action:(SEL)selector;
+ (UIBarButtonItem *)UIBarButtonItemWithImage:(UIImage *)image forState:(UIControlState)state target:(id)target action:(SEL)selector frame:(CGRect)frame;
+ (UIButton *)barButtonWithImage:(UIImage *)image forState:(UIControlState)state target:(id)target action:(SEL)selector frame:(CGRect)frame;
+ (UIButton *)barButtonWithTitle:(NSString *)title forState:(UIControlState)state target:(id)target action:(SEL)selector frame:(CGRect)frame;

@end
