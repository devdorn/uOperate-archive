//
//  EmptyPanelViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "EmptyPanelViewController.h"

@implementation EmptyPanelViewController

- (void)loadView {
    [super loadView];
    [[self view] setBackgroundColor:[UIColor whiteColor]];
    [self setTitle:@"uOperate 4TSM"];

//    XLog(@"current frame = %@", NSStringFromCGRect(self.view.frame));
    
    CGRect frame = CGRectMake(DEFAULT_MARGIN_LEFT, DEFAULT_MARGIN_TOP, self.view.frame.size.width - DEFAULT_MARGIN_RIGHT - DEFAULT_MARGIN_LEFT - 50.0f, self.view.frame.size.height - DEFAULT_MARGIN_BOTTOM);
    
    UILabel *label = [[UILabel alloc] initWithFrame:frame];
    label.numberOfLines = 0; // linebreak
    label.text = @"Some description. E.g.: please choose a Server,...\nNullam dictum semper leo, suscipit condimentum tellus iaculis sed. Duis dui eros, auctor id egestas ac, tempus ut purus. Mauris bibendum mattis tincidunt. Suspendisse a magna sit amet magna fermentum ultricies vel at nulla. Sed venenatis tincidunt gravida. Suspendisse rhoncus feugiat lacus, eget scelerisque lorem venenatis a. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Pellentesque a neque orci. Suspendisse vitae odio dui, scelerisque elementum quam.......";
    label.backgroundColor = [UIColor greenColor];
    [label sizeToFit];
    [self.view addSubview:label];
}

@end