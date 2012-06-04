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
#import "KeyLabelValue.h"

@implementation SortView
@synthesize delegate = _delegate;
@synthesize sortItems = _sortItems;
@synthesize currentSortDirection = _currentSortDirection;
@synthesize currenItemIndex = _currenItemIndex;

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
        // TBD!
        _sortItems = sortItems;
        _currentSortDirection = sortDirection;
        _currenItemIndex = index;
        _maxFrame = frame;
        
        [self setBackgroundLayer:[[BarBackgroundLayer alloc] init]];
        self.backgroundColor = [UIColor clearColor];
        self.autoresizingMask = UIViewAutoresizingFlexibleWidth;
        
        UIView *buttonContainer = [[UIView alloc] initWithFrame:frame];

        // Sort Column Button
        KeyLabelValue *firstItemText = [sortItems objectAtIndex:index];
                
        _sortColumnButton = [UIButton buttonWithType:UIButtonTypeRoundedRect];
            //    [sortColumnButton setBackgroundColor:[UIColor yellowColor]];
        [self button:_sortColumnButton setTextAndResize:[firstItemText label]];
        
        [_sortColumnButton addTarget:self action:@selector(openSortPanel:) forControlEvents:UIControlEventTouchUpInside];
        [buttonContainer addSubview:_sortColumnButton];
      
        // Sort Direction Column
        _sortDirectionButton = [UIButton buttonWithType:UIButtonTypeContactAdd];
        [self button:_sortDirectionButton setRightFromRect:_sortColumnButton.frame];
        
        [_sortDirectionButton addTarget:self action:@selector(changeSortDirection:) forControlEvents:UIControlEventTouchUpInside];
     //   [sortDirectionButton setBackgroundColor:[UIColor greenColor]];
        
        [buttonContainer addSubview:_sortDirectionButton];
        
        [self addSubview:buttonContainer];
        
        [self setHidden:YES];
    }
    return self;
}

- (void)button:(UIButton *)button setRightFromRect:(CGRect)rect {
    [button setFrame:CGRectMake(rect.origin.x + rect.size.width, 
                                _sortColumnButton.frame.origin.y + rect.size.height /2 - button.frame.size.height / 2, 
                                button.frame.size.width, rect.size.height)];
}

- (void)button:(UIButton *)button setTextAndResize:(NSString *)buttonText {
    CGSize textSize = [buttonText sizeWithFont:DEFAULT_TEXT_BOLD_FONT];
    CGSize buttonSize = CGSizeMake(textSize.width *2, 32);
    [button setFrame:CGRectMake(_maxFrame.size.width / 2 - buttonSize.width / 2, 
                                           _maxFrame.size.height / 2 - buttonSize.height / 2, 
                                           buttonSize.width, buttonSize.height)];
    [button setTitle:buttonText forState:UIControlStateNormal];
}

- (void)openSortPanel:(id)sender {
     NSLog(@"%@", NSStringFromSelector(_cmd));   
    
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
        [_sortItemsSheet showFromRect:_sortColumnButton.frame inView:self animated:YES];
    }
}

- (void)adjustLayoutToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation {
    // We don't want to reposition Actionsheet (for iPad)
    [_sortItemsSheet dismissWithClickedButtonIndex:[_sortItemsSheet cancelButtonIndex] animated:YES];
}


- (void)changeSortDirection:(id)sender {
    if (_currentSortDirection == SortDirectionAscending) {
        _currentSortDirection = SortDirectionDescending;
    }else {
        _currentSortDirection = SortDirectionAscending;
    }
    
    if ([self delegate]) {
        [[self delegate] sortView:self didSelectSortItemAtIndex:_currenItemIndex withDirection:_currentSortDirection];
    }
}

#pragma mark - ActionSheet Delegate

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex {
    NSLog(@"%@ Button Index: %d", NSStringFromSelector(_cmd), buttonIndex);
    
    if (buttonIndex <= [_sortItems count] -1) {
        if (_currenItemIndex != buttonIndex) {
            _currenItemIndex = buttonIndex;
            [self triggerSortWithCurrentValues];
        }
     }
}

- (void)triggerSortWithCurrentValues {
    // new sort, new Text
    KeyLabelValue *newItem = [_sortItems objectAtIndex:_currenItemIndex];
    if ([_sortColumnButton currentTitle] != [newItem label]) {
        [self button:_sortColumnButton setTextAndResize:[newItem label]];
        [self button:_sortDirectionButton setRightFromRect:_sortColumnButton.frame];
    }
    if ([self delegate]) {
        [[self delegate] sortView:self didSelectSortItemAtIndex:_currenItemIndex withDirection:_currentSortDirection];
    }
}

-(void)setHidden:(BOOL)hidden {
    [self setHidden:hidden animated:NO];
}

- (void)setHidden:(BOOL)hidden animated:(BOOL)animated {
    if (animated) {
        [UIView animateWithDuration:0.4 animations:^{
            [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
            [self hideView:hidden];
        } completion:^(BOOL finished) {
            if (hidden) {
                [super setHidden:hidden];
            }
        }];
    }else {
        [self hideView:hidden];
        [super setHidden:hidden];
    }
}

- (void)hideView:(BOOL)hide {
    if (hide) {
        self.frame = CGRectMake(self.frame.origin.x, 
                                (self.frame.origin.y + self.frame.size.height) * -1, 
                                self.frame.size.width, self.frame.size.height);
        [[self delegate] sortView:self didHide:YES];
    } else {
        [super setHidden:hide];
        self.frame = CGRectMake(_maxFrame.origin.x, _maxFrame.origin.y, _maxFrame.size.width, _maxFrame.size.height);
        [[self delegate] sortView:self didShowWithRect:self.frame];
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

- (void)dealloc {
    self.delegate = nil;
}

@end
