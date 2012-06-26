//
//  OperationDetailViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemDetailViewController.h"
#import "LabelValueView.h"

@implementation OperationItemDetailViewController

- (id)initWithDetailObject:(id<OperationItem>)detailObject andFrame:(CGRect)frame {
    self = [super init];
    if (self) {
        // iPhones need "done" Button
        if (!Common.isIPad) {
            UIBarButtonItem *doneItem = [[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(done:)];
            [[self navigationItem] setLeftBarButtonItem:doneItem];
        }
        _detailObject = detailObject;
        self.view.frame = frame;
    }
    return self;
}

-(void)loadView {
    [super loadView];

    LabelValueView *lableView = [[LabelValueView alloc] 
                                 initWithLabelAndValueCollection:[_detailObject lableValueListFromObject] 
                                 andFrame:self.view.frame];
    
    // we know the height from label creation process, use it to the nessesary height for ScrollView?!!
    _scrollView = [[UIScrollView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, self.view.frame.size.height)];
    _scrollView.contentSize =  CGSizeMake([lableView bottomRightCorner].x, [lableView bottomRightCorner].y);
    //        _scrollView.delegate = self;
    _scrollView.backgroundColor = [UIColor whiteColor];
    _scrollView.contentInset = UIEdgeInsetsMake(0, 0, DEFAULT_MARGIN_BOTTOM, 0);
    [_scrollView addSubview:lableView];
    
    [self setView:_scrollView]; 
}

- (void)done:(id)sender {
    [[self presentingViewController]dismissViewControllerAnimated:YES                                                       
                                                       completion:nil];
}

@end
