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
@synthesize detailObject = _detailObject;

- (id)initWithDetailObject:(id<OperationsDetail>)detailObject andFrame:(CGRect)frame
{
    self = [super init];
    if (self) {
        // iPhones need "done" Button
        if (![[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
            UIBarButtonItem *doneItem = [[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(done:)];
            [[self navigationItem] setRightBarButtonItem:doneItem];
        }
      
        LabelValueView *lableView = [[LabelValueView alloc] initWithLabelAndValueCollection:[detailObject returnLableValueListFromObject] andFrame:frame];
        
        // we know the height, can we adjust it to the nessesary? What about ScrollView?!!
        NSLog(@"bottomRightCorner = %@", NSStringFromCGPoint([lableView bottomRightCorner]));

        _scrollView = [[UIScrollView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 
                                                                     self.view.frame.size.height)];
        
        _scrollView.contentSize = 
        CGSizeMake([lableView bottomRightCorner].x, [lableView bottomRightCorner].y);
        _scrollView.delegate = self;
        [_scrollView addSubview:lableView];
        
        [self setView:_scrollView]; 
        
    }
    return self;
}

- (void)done:(id)sender {
    [[self presentingViewController]dismissViewControllerAnimated:YES                                                       
                                                       completion:nil];
}


@end
