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
        
        [self setBackgroundLayer:[[BarBackgroundLayer alloc] init]];
        self.backgroundColor = [UIColor clearColor];
        self.autoresizingMask = UIViewAutoresizingFlexibleWidth;
        
        UIView *buttonContainer = [[UIView alloc] initWithFrame:self.bounds];

        NSString *firstItemText = [sortItems objectAtIndex:index];
        //CGSize textSize = [firstItem sizeWithFont:DEFAULT_TEXT_BOLD_FONT];
        
        UIButton *sortColumnButton = [[UIButton alloc] init];
        [sortColumnButton setTitle:firstItemText forState:UIControlStateNormal];
      
        [buttonContainer addSubview:sortColumnButton];
        [sortColumnButton centerInSuperView];
        
        [self addSubview:buttonContainer];
    }
    return self;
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
