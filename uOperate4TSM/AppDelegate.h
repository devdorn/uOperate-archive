//
//  AppDelegate.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "StartViewController.h"

#import "AsynchronousApiCallDelegate.h"

@interface AppDelegate : UIResponder <UIApplicationDelegate, StartViewControllerDelegate, AsynchronousApiCallDelegate>

+ (AppDelegate *) sharedAppDelegate;

@property (nonatomic, strong) UIWindow *window;
@property (nonatomic, strong) UINavigationController *masterNavigationController;
@property (nonatomic, strong) UINavigationController *detailNavigationController;
@property (nonatomic, strong) UIViewController *savedRootViewController;

@end
