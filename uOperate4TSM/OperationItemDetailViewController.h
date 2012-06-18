//
//  OperationDetailViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseViewController.h"
#import "OperationItemDetail.h"

@interface OperationItemDetailViewController : BaseViewController<UIScrollViewDelegate>
{
    UIScrollView *_scrollView;
    CGRect _frame;
    id<OperationItemDetail> _detailObject;
}

- (id)initWithDetailObject:(id<OperationItemDetail>)detailObject andFrame:(CGRect)frame;

@end
