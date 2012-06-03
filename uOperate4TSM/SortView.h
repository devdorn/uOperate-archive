//
//  SortView.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 01.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

typedef enum {
    SortDirectionAscending,
    SortDirectionDescending
} SortDirection;

@class SortView;

@protocol SortViewDelegate
- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger *)index withDirection:(SortDirection)sortDirection;
- (void)sortView:(SortView *)sortView didShowWithRect:(CGRect)rect;
- (void)sortView:(SortView *)sortView didHide:(BOOL)hide;

@end

@interface SortView : UIView
{
    CGRect _maxFrame;
}

@property (nonatomic, weak) id<SortViewDelegate> delegate;
@property (nonatomic, strong) NSMutableArray *sortItems;
@property (nonatomic) SortDirection currentSortDirection;
@property (nonatomic) NSUInteger startIndex;


- (id)initWithFrame:(CGRect)frame sortItems:(NSMutableArray *)sortItems startSortItemIndex:(NSUInteger)index 
  andStartSortDirection:(SortDirection)sortDirection;

// Default first item sort Ascending
- (id)initWithFrame:(CGRect)frame andSortItems:(NSMutableArray *)sortItems;

- (void)setBackgroundLayer:(CALayer *)backgroundLayer;

- (void)setHidden:(BOOL)hidden animated:(BOOL)animated;

@end
