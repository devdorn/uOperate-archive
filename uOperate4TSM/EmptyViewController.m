//
//  EmptyViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "EmptyViewController.h"


@implementation EmptyViewController

- (void)loadView {
    [super loadView];
    [[self view] setBackgroundColor:[UIColor whiteColor]];
    [self setTitle:@"Empty!"];
}

//- (void)viewWillAppear:(BOOL)animated {
//    UIButton *testButton = [UIButton buttonWithType:UIButtonTypeRoundedRect];
//    [testButton setFrame:CGRectMake(30, 100, 100, 44)];
//    [testButton setTitle:@"Test" forState:UIControlStateNormal];
//    [testButton addTarget:self action:@selector(showTest:) forControlEvents:UIControlEventTouchUpInside];
//    
//    [[self view] addSubview:testButton];
//}

- (void)showTest:(id)sender {
}


@end
