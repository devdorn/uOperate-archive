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

@class SortViewController;

@protocol SortViewControllerDelegate

- (void)SortViewController:(SortViewController *)sortViewController didSelectSortItemAtIndex:(NSInteger *)index withDirection:(SortDirection)sortDirection;

@end

@interface SortViewController : UIViewController

@property (nonatomic, weak) id<SortViewControllerDelegate> delegate;
@property (nonatomic, strong) NSMutableArray *sortItems;
@property (nonatomic) SortDirection currentSortDirection;
@property (nonatomic) NSInteger *startIndex;


- (id)initWithSortItems:(NSMutableArray *)sortItems startSortItemIndex:(NSInteger *)index andStartSortDirection:(SortDirection)sortDirection;

// Default first item sort Ascending
- (id)initWithSortItems:(NSMutableArray *)sortItems;

@end