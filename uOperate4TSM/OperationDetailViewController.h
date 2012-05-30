//
//  OperationDetailViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseUIViewController.h"
#import "OperationsDetail.h"

@interface OperationDetailViewController : BaseUIViewController<UIScrollViewDelegate>
{
    UIScrollView *_scrollView;
}

- (id)initWithDetailObject:(id<OperationsDetail>)detailObject andFrame:(CGRect)frame;

@property (nonatomic, strong) id <OperationsDetail> detailObject;

@end
