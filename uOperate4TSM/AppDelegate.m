//
//  AppDelegate.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "AppDelegate.h"

#import "ServerListViewController.h"
#import "EmptyViewController.h"
#import "UIView+FindAndResignFirstResponder.h"
#import "SortView.h"
#import "SettingsListViewController.h"

#define ShowDummyView 0

@implementation AppDelegate

@synthesize window = _window;
@synthesize masterNavigationController =_masterNavigationController;
@synthesize detailNavigationController = _detailNavigationController;

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];

    // Dummy for tests
    EmptyViewController *emptyController = [[EmptyViewController alloc] init];

#if ShowDummyView
    [self setMasterNavigationController:[[UINavigationController alloc] initWithRootViewController:emptyController]];
#else
    ServerListViewController *serverListController = [[ServerListViewController alloc] init];
    [self setMasterNavigationController:[[UINavigationController alloc] initWithRootViewController:serverListController]];
#endif
    
//    SettingsListViewController *settingsController = [[SettingsListViewController alloc] initWithStyle:UITableViewStyleGrouped];
//    UINavigationController *settingsNavigationController =  [[UINavigationController alloc] initWithRootViewController:settingsController];
    
//    UITabBarController *tabBarController = [[UITabBarController alloc] init];
//    [tabBarController setViewControllers:[NSArray arrayWithObjects:serverNavigationController, settingsNavigationController, nil]];
//    [tabBarController setDelegate:self];

    // Splitview Handling for iPad
    if (Common.isIPad) {
        [self setDetailNavigationController:[[UINavigationController alloc] initWithRootViewController:emptyController]];
        
        NSArray *viewControllers = [NSArray arrayWithObjects:[self masterNavigationController], [self detailNavigationController], nil];
        UISplitViewController *splitViewController = [[UISplitViewController alloc] init];
        [splitViewController setViewControllers:viewControllers];

        [[self window] setRootViewController:splitViewController];   
        [application setStatusBarOrientation:UIInterfaceOrientationLandscapeRight animated:NO];
    } else {
        [[self window] setRootViewController:[self masterNavigationController]];   
        [application setStatusBarOrientation:UIInterfaceOrientationPortrait animated:NO];
    }
    
    // We need to know, if someone is tapping somewhere 
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] 
                                   initWithTarget:self 
                                   action:@selector(globalTap:)];
    tap.cancelsTouchesInView = NO; // So that legit taps on the table bubble up
    [self.window addGestureRecognizer:tap];
    
    self.window.backgroundColor = [UIColor whiteColor];
    [self.window makeKeyAndVisible];
    return YES;
}

- (void)globalTap:(UIGestureRecognizer *)gestureRecognizer {
//    XLog(@"%@", NSStringFromSelector(_cmd));
    [[NSNotificationCenter defaultCenter] postNotificationName:NOTIFICATION_GLOBAL_TAP 
                                                        object:self.window 
                                                      userInfo:[NSDictionary dictionaryWithObject:gestureRecognizer 
                                                                                           forKey:kGlobalGestureRecognizer]];
}

#pragma mark - UITabBarControllerDelegate
- (void)tabBarController:(UITabBarController *)tabBarController didSelectViewController:(UIViewController *)viewController {
//    XLog(@"%@", NSStringFromSelector(_cmd));    
}

- (void)applicationWillResignActive:(UIApplication *)application {
    // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
    // Use this method to pause ongoing tasks, disable timers, and throttle down OpenGL ES frame rates. Games should use this method to pause the game.
}

- (void)applicationDidEnterBackground:(UIApplication *)application {
    // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later. 
    // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
}

- (void)applicationWillEnterForeground:(UIApplication *)application {
    // Called as part of the transition from the background to the inactive state; here you can undo many of the changes made on entering the background.
}

- (void)applicationDidBecomeActive:(UIApplication *)application {
    // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
}

- (void)applicationWillTerminate:(UIApplication *)application {
    // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
}

- (void) dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


@end
