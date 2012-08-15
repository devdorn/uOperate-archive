//
//  AppDelegate.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "AppDelegate.h"

#import "ServerMenuListViewController.h"
#import "EmptyPanelViewController.h"
#import "LogInViewController.h"

@implementation AppDelegate

+ (AppDelegate *) sharedAppDelegate {
	return (AppDelegate *) [UIApplication sharedApplication].delegate;
}

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    XLog();
    self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];
    self.window.backgroundColor = [UIColor blackColor];
    
    // We need to know, if someone is tapping somewhere
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc]
                                   initWithTarget:self
                                   action:@selector(globalTap:)];
    tap.cancelsTouchesInView = NO; // So that legit taps on the table bubble up
    [self.window addGestureRecognizer:tap];
    
    StartViewController *startView = [[StartViewController alloc] init];
    startView.delegate = self;
    self.window.rootViewController = startView;

    [self.window makeKeyAndVisible];
    
    return YES;
}

- (void)globalTap:(UIGestureRecognizer *)gestureRecognizer {
    [[NSNotificationCenter defaultCenter] postNotificationName:NOTIFICATION_GLOBAL_TAP 
                                                        object:self.window 
                                                      userInfo:[NSDictionary dictionaryWithObject:gestureRecognizer 
                                                                                           forKey:kGlobalGestureRecognizer]];
}

#pragma mark - StartViewControllerDelegate
- (void)startViewControllerDidFinishStartSequence:(StartViewController *)startViewController {
    EmptyPanelViewController *emptyController = [[EmptyPanelViewController alloc] init];
    
    ServerMenuListViewController *serverListController = [[ServerMenuListViewController alloc] initWithStyle:UITableViewStyleGrouped];
    [self setMasterNavigationController:[[UINavigationController alloc] initWithRootViewController:serverListController]];

    UIViewController *viewController;

    // Splitview Handling for iPad
    if (Common.isIPad) {
        [self setDetailNavigationController:[[UINavigationController alloc] initWithRootViewController:emptyController]];
        
        NSArray *viewControllers = [NSArray arrayWithObjects:self.masterNavigationController, self.detailNavigationController, nil];
        UISplitViewController *splitViewController = [[UISplitViewController alloc] init];
        [splitViewController setViewControllers:viewControllers];

        [[UIApplication sharedApplication] setStatusBarOrientation:UIInterfaceOrientationLandscapeRight animated:NO];
        viewController = splitViewController;
    } else {
        [[UIApplication sharedApplication] setStatusBarOrientation:UIInterfaceOrientationPortrait animated:NO];
        viewController = self.masterNavigationController;
    }

    // cosmetics
    viewController.view.alpha = 0.0f;
    
    [UIView animateWithDuration:1.0 delay:0 options:UIViewAnimationCurveEaseOut animations:^{
        startViewController.view.alpha = 0.0f;
    } completion:^(BOOL finished) {
        [startViewController.view removeFromSuperview];
        self.window.rootViewController = viewController;
        [UIView animateWithDuration:0.1 delay:0 options:UIViewAnimationCurveEaseOut animations:^{
            viewController.view.alpha = 1.0f;
        } completion:NULL];
    }];
}

#pragma mark-
- (void)applicationWillResignActive:(UIApplication *)application {
//    XLog();
    // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
    // Use this method to pause ongoing tasks, disable timers, and throttle down OpenGL ES frame rates. Games should use this method to pause the game.
}

- (void)applicationDidEnterBackground:(UIApplication *)application {
//    XLog();
    // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later.
    // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
}

- (void)applicationWillEnterForeground:(UIApplication *)application {
//     XLog();
    // Called as part of the transition from the background to the inactive state; here you can undo many of the changes made on entering the background.
    // TODO: check login!!
    if (NO) {
        LogInViewController *loginController = [[LogInViewController alloc] init];
        loginController.delegate = [self.masterNavigationController.viewControllers objectAtIndex:0];
        loginController.modalPresentationStyle = UIModalPresentationFormSheet;
        [self.masterNavigationController.presentedViewController dismissModalViewControllerAnimated:NO];
        [self.masterNavigationController presentViewController:loginController animated:YES completion:NULL];
    }
}

- (void)applicationDidBecomeActive:(UIApplication *)application {
//    XLog();
    // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
}

- (void)applicationWillTerminate:(UIApplication *)application {
    // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
}

- (void) dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


@end
