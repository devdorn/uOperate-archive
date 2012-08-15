//
//  AppDelegate.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "StartViewController.h"

@interface AppDelegate : UIResponder <UIApplicationDelegate, StartViewControllerDelegate> 

+ (AppDelegate *) sharedAppDelegate;

@property (nonatomic, strong) UIWindow *window;
@property (nonatomic, strong) UINavigationController *masterNavigationController;
@property (nonatomic, strong) UINavigationController *detailNavigationController;

- (void)startViewControllerDidFinishStartSequence:(StartViewController *)startViewController;

@end
