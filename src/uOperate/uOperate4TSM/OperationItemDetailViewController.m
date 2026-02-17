//
//  OperationDetailViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemDetailViewController.h"

@implementation OperationItemDetailViewController

- (id)initWithDetailObject:(BaseOperationItem *)detailObject andFrame:(CGRect)frame {
    self = [super init];
    if (self) {
        // iPhones need "done" Button
        if (!Common.isIPad) {
            UIBarButtonItem *doneItem = [[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(done:)];
            [[self navigationItem] setLeftBarButtonItem:doneItem animated:YES];
        }
        self.detailObject = detailObject;
        _frame = frame;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.backgroundView = nil;
}

-(void)loadView {
    [super loadView];
    
    self.labelView = [[LabelValueView alloc]
                                 initWithLabelAndValueCollection:[self.detailObject labelValueListFromObject] 
                                 andFrame:CGRectMake(_frame.origin.x, _frame.origin.y, _frame.size.width, _frame.size.height)];

    self.scrollView = [[UIScrollView alloc] initWithFrame:CGRectMake(0, 0,
                                                                     _frame.size.width,
                                                                     _frame.size.height)];
    self.scrollView.contentSize =  self.labelView.contentSize;
    
    if (self.scrollView.contentSize.height > self.labelView.height) {
        self.labelView.height = self.scrollView.contentSize.height + DEFAULT_MARGIN_BOTTOM;
    }
    
    self.scrollView.backgroundColor = self.labelView.backgroundColor;
    self.scrollView.contentInset = UIEdgeInsetsMake(0, 0, DEFAULT_MARGIN_BOTTOM, 0);
    [self.scrollView addSubview:self.labelView];
    
    [self setView:self.scrollView];
    
    // adjust the size, if content is smaller
    CGRect frame = _frame;
    if (Common.isIPad) {
        if ((self.scrollView.contentSize.height + AdditionalPopUpHeight) < _frame.size.height) {
            frame = CGRectMake(_frame.origin.x, _frame.origin.y, _frame.size.width, self.scrollView.contentSize.height + AdditionalPopUpHeight);
        }
    }
    
    self.view.frame = frame;
}

- (void)done:(id)sender {
    [[self presentingViewController]dismissViewControllerAnimated:YES                                                       
                                                       completion:NULL];
}

@end
