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
- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger)index withDirection:(SortDirection)sortDirection;
- (void)sortView:(SortView *)sortView didShowWithRect:(CGRect)rect;
- (void)sortView:(SortView *)sortView didHide:(BOOL)hide;

@end

@interface SortView : UIView<UIActionSheetDelegate>
{
    CGRect _maxFrame;
    UIButton *_sortColumnButton;
    UIButton *_sortDirectionButton;
    UIActionSheet *_sortItemsSheet;
}

@property (nonatomic, weak) id<SortViewDelegate> delegate;
@property (nonatomic, strong) NSArray *sortItems;
@property (nonatomic) SortDirection currentSortDirection;
@property (nonatomic) NSInteger currenItemIndex;


- (id)initWithFrame:(CGRect)frame sortItems:(NSArray *)sortItems startSortItemIndex:(NSInteger)index andStartSortDirection:(SortDirection)sortDirection;

// Default first item sort Ascending
- (id)initWithFrame:(CGRect)frame andSortItems:(NSArray *)sortItems;

- (void)setBackgroundLayer:(CALayer *)backgroundLayer;

- (void)setHidden:(BOOL)hidden animated:(BOOL)animated;

- (void)adjustLayoutToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation;

- (void)triggerSortWithCurrentValues;

@end
