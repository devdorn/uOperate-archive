//
//  OperationDetailViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseUIViewController.h"
#import "OperationsDetail.h"

@interface OperationsDetailViewController : BaseUIViewController<UIScrollViewDelegate>
{
    UIScrollView *_scrollView;
    CGRect _frame;
    id<OperationsDetail> _detailObject;
}

- (id)initWithDetailObject:(id<OperationsDetail>)detailObject andFrame:(CGRect)frame;

@end
