//
//  SortView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 01.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//
#import "SortView.h"
#import "BarBackgroundLayer.h"
#import "UIView+Positioning.h"
#import "UIColor+Hex.h"
#import "KeyLabelValue.h"
#import "SettingsStoreUserDefaults.h"

#define kLastKeyLabelValueKey @"LastKeyLabelValueKey"
#define kLastSortDirection @"LastSortDirection"

@implementation SortView
@synthesize delegate = _delegate;
@synthesize sortItems = _sortItems;
@synthesize currentSortDirection = _currentSortDirection;
@synthesize currenItemIndex = _currenItemIndex;
@synthesize keyPrefix = _keyPrefix;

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
//    XLog(@"%@", NSStringFromSelector(_cmd));   

    UIGestureRecognizer *gestureRecognizer =  [[notification userInfo] objectForKey:kGlobalGestureRecognizer];
    CGPoint point = [gestureRecognizer locationInView:self];
    
    if (!CGRectContainsPoint([self frame], point)) {
       [self setHidden:YES animated:YES];
    }
}

- (void)saveSort {
//    XLog(@"%@", NSStringFromSelector(_cmd));     
    KeyLabelValue *sortItem = [_sortItems objectAtIndex:_currenItemIndex];

    [[SettingsStoreUserDefaults sharedStore] setObject:[sortItem key] forKey:[[self keyPrefix] stringByAppendingString:kLastKeyLabelValueKey]];
    [[SettingsStoreUserDefaults sharedStore] setInteger:_currentSortDirection forKey:[[self keyPrefix] stringByAppendingString:kLastSortDirection]];    
    [[SettingsStoreUserDefaults sharedStore] synchronize];
}

- (void)restoreSavedSort {
//    XLog(@"%@", NSStringFromSelector(_cmd));     
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    NSString *lastKeyLabelValueKey = [defaults objectForKey:[[self keyPrefix] stringByAppendingString:kLastKeyLabelValueKey]];
    
    if (lastKeyLabelValueKey) {
        _currenItemIndex = [_sortItems indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
//            XLog(@"Searching index= %d", idx);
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

- (void)changeSort:(id)sender {
//    XLog(@"%d clicked",[sender selectedSegmentIndex]);
    if ([sender selectedSegmentIndex] == 1) {
        [self toggleSortDirection];
        if (self.delegate && [self.delegate conformsToProtocol:@protocol(SortViewDelegate)]) {
            [self.delegate sortView:self didSelectSortItemAtIndex:_currenItemIndex withDirection:_currentSortDirection];
        }
    } else {
        [self openSortPanel:sender];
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
    if (sortDirection == SortDirectionAscending) {
        [_segmentedControl setImage:[UIImage imageNamed:@"up.png"] forSegmentAtIndex:1];
    } else {
        [_segmentedControl setImage:[UIImage imageNamed:@"down.png"] forSegmentAtIndex:1];
    }
}

- (void)openSortPanel:(id)sender {
//     XLog(@"%@", NSStringFromSelector(_cmd));   
    _sortItemsSheet = [[UIActionSheet alloc] initWithTitle:[NSLocalizedString(@"Choose Sort Column", @"Headline for ActionSheet") stringByAppendingString:@":"]
                                                             delegate:self
                                                    cancelButtonTitle:nil
                                               destructiveButtonTitle:nil
                                                    otherButtonTitles:nil];
    
    [_sortItemsSheet setActionSheetStyle:UIActionSheetStyleBlackTranslucent];
    
    // dynamic build of buttons
    // Btw: cancel is only shown on iPhone. This is by design!
    
    int maxCount = _sortItems.count;
    for (int i = 0; i < maxCount; i++) {
        KeyLabelValue *sortItem = [_sortItems objectAtIndex:i];
        
        [_sortItemsSheet addButtonWithTitle:[sortItem label]];
        // Last Button
        if (i + 1 == maxCount) {
            // done, add last Button "Cancel"
            [_sortItemsSheet addButtonWithTitle:@"Cancel"];
            //set index cancel button (in the set of dynamic buttons)
            [_sortItemsSheet setCancelButtonIndex:maxCount];
        }
    }
    if ([_sortItemsSheet numberOfButtons] > 0) {
        [_sortItemsSheet showFromRect:[_segmentedControl frame] inView:self animated:YES];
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
//    XLog(@"%@", NSStringFromSelector(_cmd));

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
}

- (void)setHidden:(BOOL)hidden {
    [self setHidden:hidden animated:NO];
}

- (void)setHidden:(BOOL)hidden animated:(BOOL)animated {
    if (_hideInProgress) {
        return;
    }
    
//    XLog(@"%@", NSStringFromSelector(_cmd));   

    if (!_hideInProgress) {
        _hideInProgress = YES;
    }

    if (animated) {
        [UIView animateWithDuration:0.4 animations:^{
            [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
            [self hideView:hidden];
        } completion:^(BOOL finished) {
//            XLog(@"finished = %d", finished); 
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

- (void)setBackgroundLayer:(CALayer *)backgroundLayer {
    CALayer * oldBackground = [[self.layer sublayers] objectAtIndex:0];
    if (oldBackground) {
        [self.layer replaceSublayer:oldBackground with:backgroundLayer];
    } else {
        [self.layer insertSublayer:backgroundLayer atIndex:0];
    }
}

- (void)drawRect:(CGRect)rect {
    // Background
    CAGradientLayer *gradientLayer = [[CAGradientLayer alloc] init];
    UIColor *darkColor = [UIColor colorWithHex:0x9F9F9F];
    UIColor *lightColor = [UIColor colorWithHex:0xEFEFEF];
    gradientLayer.frame = CGRectMake(0, 0, 1024, _maxFrame.size.height);
    // TODO: USE IMAGE!!!
    gradientLayer.colors = [NSArray arrayWithObjects:
                            (id)[darkColor CGColor], 
                            (id)[lightColor CGColor],
                            (id)[lightColor CGColor],
                            (id)[lightColor CGColor],
                            (id)[lightColor CGColor],
                            (id)[lightColor CGColor],
                            (id)[lightColor CGColor],
                            (id)[lightColor CGColor],
                            (id)[lightColor CGColor],
                            (id)[lightColor CGColor],
                            (id)[lightColor CGColor],
                            (id)[lightColor CGColor],
                            (id)[lightColor CGColor],
                            nil];
    [self setBackgroundLayer:gradientLayer];

    // Sort Column Button Controls
    KeyLabelValue *firstItemText = [_sortItems objectAtIndex:_currenItemIndex];
    
    _segmentedControl = [[UISegmentedControl alloc] initWithItems:
                         [NSArray arrayWithObjects:firstItemText.label, 
                          [UIImage imageNamed:@"up.png"], nil]];
    [self setSortImageWithDirection:_currentSortDirection];
    
    [_segmentedControl addTarget:self action:@selector(changeSort:) forControlEvents:UIControlEventValueChanged];
    _segmentedControl.segmentedControlStyle = UISegmentedControlStyleBar;
    _segmentedControl.tintColor = [UIColor darkGrayColor];
    [_segmentedControl setWidth:200.0f forSegmentAtIndex:0];
    [_segmentedControl setWidth:40.0f forSegmentAtIndex:1];
    
    [self addSubview:_segmentedControl];
    [_segmentedControl centerInSuperView];
    
    // Border > doesn't work!
//    CGContextRef context = UIGraphicsGetCurrentContext();
//  	CGContextSaveGState(context);
//    
//    // Add a color for red up where the colors are
//    CGColorRef redColor = [UIColor colorWithRed:1.0 green:0.0 
//                                           blue:0.0 alpha:1.0].CGColor;
//    
//    // Add down at the bottom
//    CGRect strokeRect = CGRectInset(self.bounds, 5.0, 5.0);
//    
//    CGContextSetStrokeColorWithColor(context, redColor);
//    CGContextSetLineWidth(context, 1.0);
//    CGContextStrokeRect(context, strokeRect);
//  	CGContextRestoreGState(context);
//    
//    CGContextRelease(context);
}


- (void)dealloc {
   [[NSNotificationCenter defaultCenter] removeObserver:self];
    self.delegate = nil;
}

@end
