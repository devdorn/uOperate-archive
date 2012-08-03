//
//  OperationDetailViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemDetailViewController.h"
#import "LabelValueView.h"

#define AdditionalPopUpHeight 45.0f

@implementation OperationItemDetailViewController

- (id)initWithDetailObject:(id<OperationItem>)detailObject andFrame:(CGRect)frame {
    self = [super init];
    if (self) {
        // iPhones need "done" Button
        if (!Common.isIPad) {
            UIBarButtonItem *doneItem = [[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(done:)];
            [[self navigationItem] setLeftBarButtonItem:doneItem animated:YES];
        }
        _detailObject = detailObject;
        _frame = frame;
    }
    return self;
}

-(void)loadView {
    [super loadView];

    LabelValueView *lableView = [[LabelValueView alloc] 
                                 initWithLabelAndValueCollection:[_detailObject labelValueListFromObject] 
                                 andFrame:self.view.frame];
    
    _scrollView = [[UIScrollView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, self.view.frame.size.height)];
    _scrollView.contentSize =  lableView.contentSize;
    _scrollView.backgroundColor = [UIColor whiteColor];
    _scrollView.contentInset = UIEdgeInsetsMake(0, 0, DEFAULT_MARGIN_BOTTOM, 0);
    [_scrollView addSubview:lableView];
    
    [self setView:_scrollView]; 
    
    // adjust the size, if content is smaller
    CGRect frame = _frame;
    if (Common.isIPad) {
        if ((_scrollView.contentSize.height + AdditionalPopUpHeight) < _frame.size.height) {
            frame = CGRectMake(_frame.origin.x, _frame.origin.y, _frame.size.width, _scrollView.contentSize.height + AdditionalPopUpHeight);
        }
    }
    
    self.view.frame = frame;
}

- (void)done:(id)sender {
    [[self presentingViewController]dismissViewControllerAnimated:YES                                                       
                                                       completion:NULL];
}

@end
