//
//  BasePanelViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BasePanelViewController.h"

@implementation BasePanelViewController
@synthesize currentServer = _currentServer;

- (id)initWithServer:(Server *)server {
    self = [super init];
    if (self) {
        [self setCurrentServer:server];
   }
    return self;
}

- (id)init {
    return [self initWithServer:nil];
}

- (void)loadView {
    CGRect screenFrame = [[UIScreen mainScreen] applicationFrame];
    UIView *view = [[UIView alloc] initWithFrame:screenFrame];
    [view setBackgroundColor:[UIColor whiteColor]];
    
    [self setView:view];
}

@end
