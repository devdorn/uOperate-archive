//
//  MessagePanelViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "MessagesPanelViewController.h"
#import "Server.h"

@implementation MessagesPanelViewController
@synthesize currentServer = _currentServer;

- (id)initWithServer:(Server *)server {
    self = [super init];
    if (self) {
        [self setCurrentServer:server];
        UITabBarItem *tabbarItem = [[UITabBarItem alloc] initWithTitle:@"Messages" image:[UIImage imageNamed:@"messagePanel"]  tag:100];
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
    NSString *mainTitle = (Common.isIPad) ? @"Message Panel" : @"MP";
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
    [view setBackgroundColor:[UIColor greenColor]];
    
    [self setView:view];
}

@end
