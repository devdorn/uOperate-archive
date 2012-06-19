//
//  OperationDetailViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseViewController.h"
#import "OperationItem.h"

@interface OperationItemDetailViewController : BaseViewController<UIScrollViewDelegate>
{
    UIScrollView *_scrollView;
    CGRect _frame;
    id<OperationItem> _detailObject;
}

- (id)initWithDetailObject:(id<OperationItem>)detailObject andFrame:(CGRect)frame;

@end
