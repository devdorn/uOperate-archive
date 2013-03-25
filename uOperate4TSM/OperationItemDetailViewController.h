//
//  OperationDetailViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseViewController.h"
#import "BaseOperationItem.h"
#import "LabelValueView.h"
#import "UIView+Size.h"

#define AdditionalPopUpHeight 45.0f

@interface OperationItemDetailViewController : BaseViewController<UIScrollViewDelegate> {
    CGRect _frame;
}

@property (nonatomic, weak) BaseOperationItem *detailObject;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) LabelValueView *labelView;

- (id)initWithDetailObject:(BaseOperationItem *)detailObject andFrame:(CGRect)frame;

@end
