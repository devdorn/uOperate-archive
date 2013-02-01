//
//  SortView.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 01.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class SortView;

@protocol SortViewDelegate <NSObject>
- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger)index withDirection:(SortDirection)sortDirection;
- (void)sortView:(SortView *)sortView didShowWithRect:(CGRect)rect;
- (void)sortView:(SortView *)sortView didHide:(BOOL)hide;
- (NSArray *)sortItemsForSortView:(SortView *)sortView;
- (NSString *)keyPrefixForSavedSortParameters;

@end

@interface SortView : UIView<UIActionSheetDelegate, UIPopoverControllerDelegate> {
    CGRect _maxFrame;
    UIActionSheet *_sortItemsSheet;
    UIButton *_columnSortButton;
    UIButton *_sortDirectionButton;
    BOOL _hideInProgress;
}

@property (nonatomic, weak) id<SortViewDelegate> delegate;
@property (nonatomic, strong) NSArray *sortItems;
@property (nonatomic) SortDirection currentSortDirection;
@property (nonatomic) NSInteger currenItemIndex;
@property (nonatomic) NSString *keyPrefix;
@property (nonatomic, strong) UIPopoverController *popoverController;


- (id)initWithFrame:(CGRect)frame sortItems:(NSArray *)sortItems startSortItemIndex:(NSInteger)index andStartSortDirection:(SortDirection)sortDirection;

// Default first item sort Ascending
- (id)initWithFrame:(CGRect)frame andSortItems:(NSArray *)sortItems;

- (id)initWithFrame:(CGRect)frame;

- (void)setHidden:(BOOL)hidden animated:(BOOL)animated;

- (void)adjustLayoutToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation;

- (void)triggerSortWithCurrentValues;

@end
