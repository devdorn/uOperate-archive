//
//  MessagePanelViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "StatusPanelViewController.h"
#import "Server.h"

@implementation StatusPanelViewController
@synthesize currentServer = _currentServer;

- (id)initWithServer:(Server *)server {
    self = [super init];
    if (self) {
        [self setCurrentServer:server];
        UITabBarItem *tabbarItem = [[UITabBarItem alloc] initWithTitle:@"Status" image:[UIImage imageNamed:@"statusPanel"]  tag:100];
        [self setTabBarItem:tabbarItem];
    }
    return self;
}

- (id)init {
    return [self initWithServer:nil];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    // shorter Headline for iPhone
    NSString *mainTitle = (Common.isIPad) ? @"Status Panel" : @"SP";
    NSString *headline = [NSString stringWithFormat:@"%@ (%@)", [[self currentServer] serverName], mainTitle];

    // in case we live in a tabbar Controller ;)
    if (self.tabBarController) {
        self.tabBarController.title = headline;
    } else {
         [self setTitle:headline];
    }
}

- (void)loadView {
    CGRect screenFrame = [[UIScreen mainScreen] applicationFrame];
    UIView *view = [[UIView alloc] initWithFrame:screenFrame];
    [view setBackgroundColor:[UIColor yellowColor]];
    
    [self setView:view];
}
@end
