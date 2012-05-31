//
//  SortView.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 31.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

typedef enum {
    SortDirectionAscending,
    SortDirectionDescending
} SortDirection;

@class SortView;

@protocol SortViewDelegate

- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger *)index withDirection:(SortDirection)sortDirection;

@end

@interface SortView : UIView

@property (nonatomic, weak) id<SortViewDelegate> delegate;
@property (nonatomic, strong) NSMutableArray *sortItems;
@property (nonatomic) SortDirection currentSortDirection;
@property (nonatomic) NSInteger *startIndex;

- (id)initWithSortItmes:(NSMutableArray *)sortItems startSortItemIndex:(NSInteger *)index andStartSortDirection:(SortDirection)sortDirection;

// Default first item sort Ascending
- (id)initWithSortItmes:(NSMutableArray *)sortItems;

@end