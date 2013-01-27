//
//  SortView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 01.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//
#import "SortView.h"
#import "UIView+Positioning.h"
#import "KeyLabelValue.h"
#import "SettingsStoreUserDefaults.h"

#import "ButtonTableViewController.h"
#import "PopoverBackgroundView.h"

#define kLastKeyLabelValueKey @"LastKeyLabelValueKey"
#define kLastSortDirection @"LastSortDirection"

@implementation SortView

- (id)initWithFrame:(CGRect)frame {
    return [self initWithFrame:frame andSortItems:[NSMutableArray array]];
}

// Default first item sort Ascending
- (id)initWithFrame:(CGRect)frame andSortItems:(NSArray *)sortItems {
    return [self initWithFrame:frame sortItems:sortItems 
                startSortItemIndex:0 
             andStartSortDirection:SortDirectionAscending];
}

- (id)initWithFrame:(CGRect)frame sortItems:(NSArray *)sortItems startSortItemIndex:(NSInteger)index 
  andStartSortDirection:(SortDirection)sortDirection {
    self = [super initWithFrame:frame];
    if (self) {
        _sortItems = sortItems;
        _currentSortDirection = sortDirection;
        _currenItemIndex = index;
        [self setAutoresizingMask:UIViewAutoresizingFlexibleWidth];
        [self setHidden:YES];
    }
    return self;
}

- (NSString *)keyPrefix {
    if (!_keyPrefix  && [self delegate] && [[self delegate] conformsToProtocol:@protocol(SortViewDelegate)]) {
        _keyPrefix =  [[self delegate] keyPrefixForSavedSortParameters];
     }

    return _keyPrefix;
}

- (void)setFrame:(CGRect)frame {
    [super setFrame:frame];
    // set the new frame
    if (CGRectIsEmpty(_maxFrame)) {
        _maxFrame = frame;
    } else {
        //only set new width (eg. because auf rotation)
        _maxFrame = CGRectMake(_maxFrame.origin.x, _maxFrame.origin.y, frame.size.width, _maxFrame.size.height);
    }
}

- (void)tapOut:(NSNotification *)notification {
    UIGestureRecognizer *gestureRecognizer =  [[notification userInfo] objectForKey:kGlobalGestureRecognizer];
    CGPoint point = [gestureRecognizer locationInView:self];
    
    CGRect popoverFrame = self.frame;
    
    if (self.popoverController && self.popoverController.isPopoverVisible) {
        UIViewController *tmpController = self.popoverController.contentViewController;
        CGRect tmpFrame = tmpController.view.frame;
        
        popoverFrame = CGRectMake(tmpFrame.origin.x, tmpFrame.origin.y, tmpController.contentSizeForViewInPopover.width, tmpController.contentSizeForViewInPopover.height);
    }
    
    // ignore me and the popovercontroller
    if (!CGRectContainsPoint([self frame], point)
        && !CGRectContainsPoint(popoverFrame, point))
    {
       [self setHidden:YES animated:YES];
    }
}

- (void)saveSort {
    KeyLabelValue *sortItem = [_sortItems objectAtIndex:_currenItemIndex];

    [[SettingsStoreUserDefaults sharedStore] setObject:[sortItem key] forKey:[[self keyPrefix] stringByAppendingString:kLastKeyLabelValueKey]];
    [[SettingsStoreUserDefaults sharedStore] setInteger:_currentSortDirection forKey:[[self keyPrefix] stringByAppendingString:kLastSortDirection]];    
    [[SettingsStoreUserDefaults sharedStore] synchronize];
}

- (void)restoreSavedSort {
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    NSString *lastKeyLabelValueKey = [defaults objectForKey:[[self keyPrefix] stringByAppendingString:kLastKeyLabelValueKey]];
    
    if (lastKeyLabelValueKey) {
        _currenItemIndex = [_sortItems indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
            if ([obj class] == [KeyLabelValue class]) {
                if ([[(KeyLabelValue *)obj key] isEqual:lastKeyLabelValueKey]) {
                    *stop = YES;
                    return YES;
                }
            }
            return NO;
        }];
        
        if (self.currenItemIndex > [_sortItems count] -1) {
            self.currenItemIndex = 0;
        }
    }
    
    id lastSortDirection = [defaults objectForKey:[[self keyPrefix] stringByAppendingString:kLastSortDirection]];
    if (lastSortDirection) {
        self.currentSortDirection =  [lastSortDirection intValue];
    }
}

- (void)changeSort:(id)sender event:(UIEvent *)event {
    if ([sender isEqual:_sortDirectionButton]) {
        [self toggleSortDirection];
    } else {
        _columnSortButton.selected = YES;
        [self openSortPopUp:sender event:event];
    }
    [self saveSort];
}

- (void)toggleSortDirection {
    if (self.currentSortDirection == SortDirectionAscending) {
        self.currentSortDirection = SortDirectionDescending;
    } else {
        self.currentSortDirection = SortDirectionAscending;
    }
    [self setSortImageWithDirection:_currentSortDirection];
    _sortDirectionButton.accessibilityValue = [Common textForSortDirection:_currentSortDirection];

    if (self.delegate && [self.delegate conformsToProtocol:@protocol(SortViewDelegate)]) {
        [self.delegate sortView:self didSelectSortItemAtIndex:_currenItemIndex withDirection:_currentSortDirection];
    }
}

- (void)setSortImageWithDirection:(SortDirection)sortDirection {
    UIImage *sortNormalImage = [[UTThemeManager sharedTheme]sortDirectionButtonImageForState:UIControlStateNormal sortDirection:sortDirection];
    UIImage *sortSelectedImage = [[UTThemeManager sharedTheme]sortDirectionButtonImageForState:UIControlStateSelected sortDirection:sortDirection];
    UIImage *sortHighlightedImage = [[UTThemeManager sharedTheme]sortDirectionButtonImageForState:UIControlStateHighlighted sortDirection:sortDirection];
    UIImage *sortDisabledImage = [[UTThemeManager sharedTheme]sortDirectionButtonImageForState:UIControlStateDisabled sortDirection:sortDirection];
    
    [_sortDirectionButton setImage:sortNormalImage forState:UIControlStateNormal];
    [_sortDirectionButton setImage:sortSelectedImage forState:UIControlStateSelected];
    [_sortDirectionButton setImage:sortHighlightedImage forState:UIControlStateHighlighted];
    [_sortDirectionButton setImage:sortDisabledImage forState:UIControlStateDisabled];
}

- (void)openSortPopUp:(id)sender event:(UIEvent *)event {
    if (self.popoverController && self.popoverController.isPopoverVisible) {
        [self hidePopOver];
        return;
    }

    NSString *title = [Common localizedStringWithLocalisationPrefix:@"SortView.ActionSheet.headline"];
    NSMutableArray *buttonTitles = [[NSMutableArray alloc] init];
    
    for (KeyLabelValue *sortItem in _sortItems) {
        [buttonTitles addObject:[sortItem label]];
    }

    if (Common.isIPad) {
        ButtonTableViewController *viewController = [[ButtonTableViewController alloc] initWithButtonTextList:buttonTitles];
        viewController.title = title;
        viewController.onDidClickedButton = ^(ButtonTableViewController *buttonController, NSInteger buttonIndex) {
            self.currenItemIndex = buttonIndex;
            [self saveSort];
            [self triggerSortWithCurrentValues];
        };
        UINavigationController *navController = [[UINavigationController alloc]initWithRootViewController:viewController];
        
        self.popoverController = [[UIPopoverController alloc] initWithContentViewController:navController];
        self.popoverController.delegate = self;
        // we must reset background for the popovers with special BackgroundView
        [navController.navigationBar setBackgroundImage:nil forBarMetrics:UIBarMetricsDefault];
        self.popoverController.popoverBackgroundViewClass = [PopoverBackgroundView class];
        self.popoverController.popoverContentSize = CGSizeMake(self.popoverController.popoverContentSize.width,
                                                               viewController.view.frame.size.height);
        
        CGRect rect = [self convertRect:[sender bounds] fromView:sender];
        [self.popoverController presentPopoverFromRect:rect
                                                inView:self
                              permittedArrowDirections:UIPopoverArrowDirectionAny
                                              animated:YES];
    } else {
        _sortItemsSheet = [[UIActionSheet alloc] initWithTitle:title
                                                      delegate:self
                                             cancelButtonTitle:nil
                                        destructiveButtonTitle:nil
                                             otherButtonTitles:nil];
        
        [_sortItemsSheet setActionSheetStyle:UIActionSheetStyleBlackTranslucent];
        
        // dynamic build of buttons
        // Btw: cancel is only shown on iPhone. This is by design!
        int maxCount = buttonTitles.count;
        for (int i = 0; i < maxCount; i++) {
            NSString *buttonTitle = [buttonTitles objectAtIndex:i];
            [_sortItemsSheet addButtonWithTitle:buttonTitle];
            // Last Button
            if (i + 1 == maxCount) {
                // done, add last Button "Cancel"
                [_sortItemsSheet addButtonWithTitle:[Common localizedStringWithLocalisationPrefix:@"SortView.ActionSheet.cancelButton.title"]];
                //set index cancel button (in the set of dynamic buttons)
                [_sortItemsSheet setCancelButtonIndex:maxCount];
            }
        }
        if ([_sortItemsSheet numberOfButtons] > 0) {
            [_sortItemsSheet showFromRect:[_columnSortButton frame] inView:self animated:YES];
        }
    }
}

#pragma mark - ActionSheet Delegate
- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex {
//    XLog(@"%@ Button Index: %d", NSStringFromSelector(_cmd), buttonIndex);
    if (buttonIndex <= [self.sortItems count] -1) {
        if (self.currenItemIndex != buttonIndex) {
            self.currenItemIndex = buttonIndex;
            [self saveSort];
            [self triggerSortWithCurrentValues];
        }
     }
    [self hidePopOver];
}

- (void)triggerSortWithCurrentValues {
    [self restoreSavedSort];
    
    KeyLabelValue *newItem = [self.sortItems objectAtIndex:self.currenItemIndex];
    NSString *currentTitle = _columnSortButton.titleLabel.text;
    
    // new sort, new Text
    if (currentTitle != [newItem label]) {
        [_columnSortButton setTitle:newItem.label forState:UIControlStateNormal];
        _columnSortButton.accessibilityValue = newItem.label;
    }
    
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(SortViewDelegate)]) {
        [[self delegate] sortView:self 
         didSelectSortItemAtIndex:self.currenItemIndex 
                    withDirection:self.currentSortDirection];
    }
}

#pragma Popover Delegate
- (void)popoverControllerDidDismissPopover:(UIPopoverController *)popoverController {
    _columnSortButton.selected = NO;
}

#pragma mark -

- (void)setHidden:(BOOL)hidden {
    [self setHidden:hidden animated:NO];
}

- (void)setHidden:(BOOL)hidden animated:(BOOL)animated {
    if (_hideInProgress) {
        return;
    }

    if (!_hideInProgress) {
        _hideInProgress = YES;
    }

    [self hidePopOver];
    
    if (animated) {
        [UIView animateWithDuration:0.4 animations:^{
            [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
            [self hideView:hidden];
        } completion:^(BOOL finished) {
            if (hidden) {
                [super setHidden:hidden];
            }
           _hideInProgress = NO;
        }];
    } else {
        [self hideView:hidden];
        [super setHidden:hidden];
        _hideInProgress = NO;
    }
}

- (void)hideView:(BOOL)hide {
    _columnSortButton.selected = NO;
    if (hide) {
        self.frame = CGRectMake(self.frame.origin.x, 
                                (self.frame.origin.y + self.frame.size.height) * -1, 
                                self.frame.size.width, self.frame.size.height);
        [[NSNotificationCenter defaultCenter] removeObserver:self];
        if (self.delegate && [self.delegate conformsToProtocol:@protocol(SortViewDelegate)]) {
            [self.delegate sortView:self didHide:YES];
        }
    } else {
        [super setHidden:NO];
        self.frame = _maxFrame;
        
        // we need to knwo when taped outside
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(tapOut:) 
                                                     name:NOTIFICATION_GLOBAL_TAP
                                                   object:self.window];

        if (self.delegate && [self.delegate conformsToProtocol:@protocol(SortViewDelegate)]) {
            [self.delegate sortView:self didShowWithRect:self.frame];
        }
     }
}

- (void)hidePopOver {
    if (self.popoverController && self.popoverController.isPopoverVisible) {
        [self.popoverController dismissPopoverAnimated:YES];
    } 
    _columnSortButton.selected = NO;
}

- (void)adjustLayoutToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation {
    // We don't want to reposition popover for iPad
    [self hidePopOver];
}

- (void)drawRect:(CGRect)rect {
    UIImageView *backgroundView =  [[UTThemeManager sharedTheme]backgroundImageViewForSortView];
    [self addSubview:backgroundView ];
    [self sendSubviewToBack:backgroundView ];
    
    // Sort Column Button Controls
    KeyLabelValue *firstItemText = [_sortItems objectAtIndex:_currenItemIndex];
    
    CGRect columnSortFrame = CGRectMake(7.0f, 0.0f, 200.0f, 32.0f);
    _columnSortButton = [UTThemeManager barButtonWithTitle:firstItemText.label
                                                  forState:UIControlStateNormal
                                                    target:self action:@selector(changeSort:event:) frame:columnSortFrame];
    [_columnSortButton centerVerticallyInRect:rect];
    _columnSortButton.accessibilityLabel = @"Sort by column";
    _columnSortButton.accessibilityValue = firstItemText.label;
    [self addSubview:_columnSortButton];

    CGRect sortDirectionFrame = CGRectMake(columnSortFrame.origin.x + columnSortFrame.size.width + 10.0f, 0.0f, 40.0f, 32.0f);

    _sortDirectionButton = [UTThemeManager barButtonWithImage:nil forState:UIControlStateNormal target:self action:@selector(changeSort:event:) frame:sortDirectionFrame];
    [self setSortImageWithDirection:_currentSortDirection];
    [_sortDirectionButton centerVerticallyInRect:rect];
    _sortDirectionButton.accessibilityLabel = @"Sort direction";
    _sortDirectionButton.accessibilityValue = [Common textForSortDirection:_currentSortDirection];
    
    [self addSubview:_sortDirectionButton];
}

- (void)dealloc {
   [[NSNotificationCenter defaultCenter] removeObserver:self];
    self.delegate = nil;
}

@end
