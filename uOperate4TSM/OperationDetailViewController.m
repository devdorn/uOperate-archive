//
//  OperationDetailViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationDetailViewController.h"
#import "LabelValueView.h"
@implementation OperationDetailViewController

- (id)initWithDetailObject:(id<OperationsDetail>)detailObject andFrame:(CGRect)frame {
    self = [super init];
    if (self) {
        // iPhones need "done" Button
        if (![[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
            UIBarButtonItem *doneItem = [[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(done:)];
            [[self navigationItem] setRightBarButtonItem:doneItem];
            _detailObject = detailObject;
            _frame = frame;
        }
    }
    return self;
}

-(void)loadView {
    LabelValueView *lableView = [[LabelValueView alloc] 
                                 initWithLabelAndValueCollection:[_detailObject returnLableValueListFromObject] 
                                 andFrame:_frame];
    
    // we know the height from label creation process, use it to the nessesary height for ScrollView?!!
    _scrollView = [[UIScrollView alloc] initWithFrame:CGRectMake(0, 0, _frame.size.width, _frame.size.height)];
    _scrollView.contentSize =  CGSizeMake([lableView bottomRightCorner].x, [lableView bottomRightCorner].y);
    //        _scrollView.delegate = self;
    _scrollView.backgroundColor = [UIColor whiteColor];
    _scrollView.contentInset = UIEdgeInsetsMake(0, 0, kBottomMargin, 0);
    [_scrollView addSubview:lableView];
    
    [self setView:_scrollView]; 
}

- (void)done:(id)sender {
    [[self presentingViewController]dismissViewControllerAnimated:YES                                                       
                                                       completion:nil];
}


@end
