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

@implementation SortView
@synthesize delegate = _delegate;
@synthesize sortItems = _sortItems;
@synthesize currentSortDirection = _currentSortDirection;
@synthesize startIndex = _startIndex;

- (id)initWithFrame:(CGRect)frame {
    return [self initWithFrame:frame andSortItems:[NSMutableArray array]];
}

// Default first item sort Ascending
- (id)initWithFrame:(CGRect)frame andSortItems:(NSMutableArray *)sortItems {
    return [self initWithFrame:frame sortItems:sortItems 
                startSortItemIndex:0 
             andStartSortDirection:SortDirectionAscending];
}

- (id)initWithFrame:(CGRect)frame sortItems:(NSMutableArray *)sortItems startSortItemIndex:(NSUInteger)index 
  andStartSortDirection:(SortDirection)sortDirection {
    
    self = [super initWithFrame:frame];
    
    if (self) {
        // TBD!
        _sortItems = sortItems;
        _currentSortDirection = sortDirection;
        _startIndex = index;
        _maxFrame = frame;
        
        [self setBackgroundLayer:[[BarBackgroundLayer alloc] init]];
        self.backgroundColor = [UIColor clearColor];
        self.autoresizingMask = UIViewAutoresizingFlexibleWidth;
        
        UIView *buttonContainer = [[UIView alloc] initWithFrame:frame];

        // Sort Column Button
        NSString *firstItemText = [sortItems objectAtIndex:index];
        CGSize textSize = [firstItemText sizeWithFont:DEFAULT_TEXT_BOLD_FONT];
                
        UIButton *sortColumnButton = [UIButton buttonWithType:UIButtonTypeRoundedRect];
        CGSize buttonSize = CGSizeMake(textSize.width *2, 32);
    //    [sortColumnButton setBackgroundColor:[UIColor yellowColor]];
        
        [sortColumnButton setFrame:CGRectMake(frame.size.width / 2 - buttonSize.width / 2, 
                                              frame.size.height / 2 - buttonSize.height / 2, 
                                              buttonSize.width, buttonSize.height)];
        [sortColumnButton setTitle:firstItemText forState:UIControlStateNormal];
        [sortColumnButton addTarget:self action:@selector(openSortPanel:) forControlEvents:UIControlEventTouchUpInside];
        [buttonContainer addSubview:sortColumnButton];
      
        // Sort Direction Column
        UIButton *sortDirectionButton = [UIButton buttonWithType:UIButtonTypeContactAdd];
        [sortDirectionButton setFrame:CGRectMake(sortColumnButton.frame.origin.x + sortColumnButton.frame.size.width, 
                                              sortColumnButton.frame.origin.y + sortColumnButton.frame.size.height /2 - sortDirectionButton.frame.size.height / 2, 
                                              sortDirectionButton.frame.size.width, sortDirectionButton.frame.size.height)];
        [sortDirectionButton addTarget:self action:@selector(changeSortDirection:) forControlEvents:UIControlEventTouchUpInside];
     //   [sortDirectionButton setBackgroundColor:[UIColor greenColor]];
        
        [buttonContainer addSubview:sortDirectionButton];
        
        [self addSubview:buttonContainer];
        
        [self setHidden:YES];
    }
    return self;
}

- (void)changeSortDirection:(id)sender {
    NSLog(@"%@", NSStringFromSelector(_cmd));     
}

- (void)openSortPanel:(id)sender {
     NSLog(@"%@", NSStringFromSelector(_cmd));     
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
        self.frame = CGRectMake(self.frame.origin.x, (self.frame.origin.y + self.frame.size.height) * -1, self.frame.size.width, self.frame.size.height);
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
