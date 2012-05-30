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
        
        [self setView:lableView]; 

        [[self view] setBackgroundColor:[UIColor whiteColor]];
    }
    return self;
}

- (void)done:(id)sender {
    [[self presentingViewController]dismissViewControllerAnimated:YES                                                       
                                                       completion:nil];
}


@end
