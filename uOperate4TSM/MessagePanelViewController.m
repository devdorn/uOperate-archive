//
//  MessagePanelViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "MessagePanelViewController.h"

@implementation MessagePanelViewController

- (id)init
{
    self = [super init];
    if (self) {
        [self setTitle:@"Messages"];
    }
    return self;
}

- (void)loadView {
    CGRect screenFrame = [[UIScreen mainScreen] applicationFrame];
    UIView *view = [[UIView alloc] initWithFrame:screenFrame];
    [view setBackgroundColor:[UIColor grayColor]];
    
    [self setView:view];
}

@end
