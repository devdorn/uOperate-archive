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
        
        [self setBackgroundColor:[UIColor clearColor]];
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
    
    if (!CGRectContainsPoint([self frame], point)) {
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
    if ([sender selectedSegmentIndex] == 1) {
        [self toggleSortDirection];
        if (self.delegate && [self.delegate conformsToProtocol:@protocol(SortViewDelegate)]) {
            [self.delegate sortView:self didSelectSortItemAtIndex:_currenItemIndex withDirection:_currentSortDirection];
        }
    } else {
        [self openSortPopUp:sender event:event];
    }

    [self saveSort];
    [_segmentedControl setSelectedSegmentIndex:-1];
}

- (void)toggleSortDirection {
    if (self.currentSortDirection == SortDirectionAscending) {
        self.currentSortDirection = SortDirectionDescending;
    }else {
        self.currentSortDirection = SortDirectionAscending;
    }
    [self setSortImageWithDirection:_currentSortDirection];
}

- (void)setSortImageWithDirection:(SortDirection)sortDirection {
    [_segmentedControl setImage:
     [[UTThemeManager sharedTheme]sortImageForDirection:sortDirection]
              forSegmentAtIndex:1];
}


- (void)openSortPopUp:(id)sender event:(UIEvent *)event {
    if (self.popoverController && self.popoverController.isPopoverVisible) {
        [self.popoverController dismissPopoverAnimated:YES];
        return;
    }

    NSString *title = [Common localizedStringWithLocalisationPrefix:@"SortView.ActionSheet.headline"];
    NSMutableArray *buttonTitles = [[NSMutableArray alloc] init];
    
    for (KeyLabelValue *sortItem in _sortItems) {
        [buttonTitles addObject:[sortItem label]];
    }

    if (Common.isIPad) {
        ButtonTableViewController *viewController = [[ButtonTableViewController alloc] initWithButtonTextList:buttonTitles];
        // TODO: calculate height of buttons!
        CGFloat height = (buttonTitles.count * viewController.buttonHeight) + 35.0f; //margin?
        
        viewController.view.frame = CGRectMake(0, 0, 300.0f, height);
        viewController.title = title;
        viewController.onDidClickedButton = ^(ButtonTableViewController *buttonController, NSInteger buttonIndex) {
            self.currenItemIndex = buttonIndex;
            [self saveSort];
            [self triggerSortWithCurrentValues];
        };
        UINavigationController *navController = [[UINavigationController alloc]initWithRootViewController:viewController];
        
        self.popoverController = [[UIPopoverController alloc] initWithContentViewController:navController];
        // we must reset background for the popovers with special BackgroundView
        [navController.navigationBar setBackgroundImage:nil forBarMetrics:UIBarMetricsDefault];
        self.popoverController.popoverBackgroundViewClass = [PopoverBackgroundView class];
        self.popoverController.popoverContentSize = CGSizeMake(viewController.view.frame.size.width,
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
            [_sortItemsSheet showFromRect:[_segmentedControl frame] inView:self animated:YES];
        }
    }
}

- (void)adjustLayoutToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation {
    // We don't want to reposition Actionsheet (for iPad)
    [_sortItemsSheet dismissWithClickedButtonIndex:[_sortItemsSheet cancelButtonIndex] animated:YES];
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
}

- (void)triggerSortWithCurrentValues {
    [self restoreSavedSort];
    
    KeyLabelValue *newItem = [self.sortItems objectAtIndex:self.currenItemIndex];
    NSString *currentTitle = [_segmentedControl titleForSegmentAtIndex:0];
    
    // new sort, new Text
    if (currentTitle != [newItem label]) {
        [_segmentedControl setTitle:[newItem label] forSegmentAtIndex:0];
    }
    
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(SortViewDelegate)]) {
        [[self delegate] sortView:self 
         didSelectSortItemAtIndex:self.currenItemIndex 
                    withDirection:self.currentSortDirection];
    }
    
    if (self.popoverController && self.popoverController.isPopoverVisible) {
        [self.popoverController dismissPopoverAnimated:YES];
    }
}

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
//        XLog(@"frame with %f, height %f", self.frame.size.width, self.frame.size.height);
     }
}

- (void)drawRect:(CGRect)rect {
    //self.backgroundColor = [[UTThemeManager sharedTheme]sortViewBackgroundColor];
    UIImageView *backgroundView =  [[UTThemeManager sharedTheme]backgroundImageViewForSortView];
    [self addSubview:backgroundView ];
    [self sendSubviewToBack:backgroundView ];
    
    // Sort Column Button Controls
    KeyLabelValue *firstItemText = [_sortItems objectAtIndex:_currenItemIndex];
    
    _segmentedControl = [[UISegmentedControl alloc] initWithItems:
                         [NSArray arrayWithObjects:firstItemText.label, 
                          [[UTThemeManager sharedTheme]sortImageForDirection:SortDirectionAscending], nil]];
    [self setSortImageWithDirection:_currentSortDirection];
    
    [_segmentedControl addTarget:self action:@selector(changeSort:event:) forControlEvents:UIControlEventValueChanged];
    _segmentedControl.segmentedControlStyle = UISegmentedControlStyleBar;
    [_segmentedControl setWidth:200.0f forSegmentAtIndex:0];
    [_segmentedControl setWidth:40.0f forSegmentAtIndex:1];
    
    [self addSubview:_segmentedControl];
 //   [_segmentedControl centerInSuperView];
}

- (void)dealloc {
   [[NSNotificationCenter defaultCenter] removeObserver:self];
    self.delegate = nil;
}

@end
