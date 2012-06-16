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
    self = [super initWithServer:server andStyle:UITableViewStylePlain];
    if (self) {
//        UITabBarItem *tabbarItem = [[UITabBarItem alloc] initWithTitle:@"Status" image:[UIImage imageNamed:@"statusPanel"]  tag:100];
//        [self setTabBarItem:tabbarItem];
        [[self view] setBackgroundColor:[UIColor greenColor]];
    }
    return self;
}

//- (void)viewWillAppear:(BOOL)animated {
//    [super viewWillAppear:animated];
//    // shorter Headline for iPhone
//    NSString *mainTitle = (Common.isIPad) ? @"Status Panel" : @"SP";
//    NSString *headline = [NSString stringWithFormat:@"%@ (%@)", [[self currentServer] serverName], mainTitle];
//
//    // in case we live in a tabbar Controller ;)
//    if (self.tabBarController) {
//        self.tabBarController.title = headline;
//    } else {
//        [self setTitle:headline];
//    }
//}

@end
