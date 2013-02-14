//
//  OperationDetailViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseViewController.h"
#import "BaseOperationItem.h"

@interface OperationItemDetailViewController : BaseViewController<UIScrollViewDelegate> {
    UIScrollView *_scrollView;
    BaseOperationItem *_detailObject;
    CGRect _frame;
}

- (id)initWithDetailObject:(BaseOperationItem *)detailObject andFrame:(CGRect)frame;

@end
