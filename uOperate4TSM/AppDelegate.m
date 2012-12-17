//
//  AppDelegate.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "AppDelegate.h"

#import "TsmServerMenuListViewController.h"
#import "EmptyPanelViewController.h"
#import "UTTheme.h"

#import <RestKit/RestKit.h>

#if RUN_KIF_TESTS
#import "TestController.h"
#endif

@implementation AppDelegate

+ (AppDelegate *)sharedAppDelegate {
	return (AppDelegate *) [UIApplication sharedApplication].delegate;
}

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];

    // initialize theme manager and appearance proxies
    [UTThemeManager customizeAppAppearance];
    
    // We need to know, if someone is tapping somewhere
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc]
                                   initWithTarget:self
                                   action:@selector(globalTap:)];
    tap.cancelsTouchesInView = NO; // So that legit taps on the table bubble up
    [self.window addGestureRecognizer:tap];
    
    // RestKit Network Notification
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(reachabilityDidChange:)
     name:RKReachabilityDidChangeNotification object:nil];

    // global authentication notification
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(authenticationNeeded:)
                                                 name:NOTIFICATION_AUTHENTICATION_NEEDED
                                               object:nil];
    
    if (Common.isIPad) {
        [[UIApplication sharedApplication] setStatusBarOrientation:UIInterfaceOrientationLandscapeRight animated:NO];
    } else {
        [[UIApplication sharedApplication] setStatusBarOrientation:UIInterfaceOrientationPortrait animated:NO];
    }
    
    [self initStartView];
    [self.window makeKeyAndVisible];

#if RUN_KIF_TESTS
    [[TestController sharedInstance] startTestingWithCompletionBlock:^{
        // Exit after the tests complete so that CI knows we're done
        exit([[TestController sharedInstance] failureCount]);
    }];
#endif
    
    return YES;
}

- (void)authenticationNeeded:(NSNotification *)notification {
}

- (void)reachabilityDidChange:(NSNotification *)notification {
//    RKReachabilityObserver* observer = (RKReachabilityObserver *) [notification object];
//    RKReachabilityNetworkStatus status = [observer networkStatus];
//    if (RKReachabilityNotReachable == status) {
//        XLog(@"No network access!");
//    } else if (RKReachabilityReachableViaWiFi == status) {
//        XLog(@"Online via WiFi!");
//    } else if (RKReachabilityReachableViaWWAN == status) {
//        XLog(@"Online via Edge or 3G!");
//    }
}

// iOS6
- (NSUInteger)application:(UIApplication *)application supportedInterfaceOrientationsForWindow:(UIWindow *)window {
    return [self.masterNavigationController.visibleViewController supportedInterfaceOrientations];
}

- (void)globalTap:(UIGestureRecognizer *)gestureRecognizer {
    [[NSNotificationCenter defaultCenter] postNotificationName:NOTIFICATION_GLOBAL_TAP 
                                                        object:self.window 
                                                      userInfo:[NSDictionary dictionaryWithObject:gestureRecognizer 
                                                                                           forKey:kGlobalGestureRecognizer]];
}

#pragma mark - StartViewControllerDelegate
- (void)startViewControllerDidFinishStartSequence:(StartViewController *)startViewController {
    // TODO: not optimal choose another solution! Don't save the rootController end stuff!
    if (!self.savedRootViewController) {
        EmptyPanelViewController *emptyController = [[EmptyPanelViewController alloc] init];
        
        TsmServerMenuListViewController *serverListController = [[TsmServerMenuListViewController alloc] initWithStyle:UITableViewStyleGrouped];
        [self setMasterNavigationController:[[UINavigationController alloc] initWithRootViewController:serverListController]];
        
        UIViewController *viewController;
        
        // Splitview Handling for iPad
        if (Common.isIPad) {
            [self setDetailNavigationController:[[UINavigationController alloc] initWithRootViewController:emptyController]];
            
            NSArray *viewControllers = [NSArray arrayWithObjects:self.masterNavigationController,
                                        self.detailNavigationController, nil];
            UISplitViewController *splitViewController = [[UISplitViewController alloc] init];
            [splitViewController setViewControllers:viewControllers];
            viewController = splitViewController;
        } else {
            viewController = self.masterNavigationController;
        }
        
        // cosmetics
        viewController.view.alpha = 0.0f;
        self.savedRootViewController = viewController;
    }
   
    [UIView animateWithDuration:1.0 delay:0 options:UIViewAnimationCurveEaseOut animations:^{
        startViewController.view.alpha = 0.0f;
    } completion:^(BOOL finished) {
        self.window.rootViewController = self.savedRootViewController;
        [startViewController.view removeFromSuperview];
        [UIView animateWithDuration:0.1 delay:0 options:UIViewAnimationCurveEaseOut animations:^{
            self.window.rootViewController.view.alpha = 1.0f;
        } completion:NULL];
    }];
}

- (void)initStartView {
// not optimal. Choose another solution! Like one extra workflow for the order process!
//    StartViewController *startView = [[StartViewController alloc] init];
//    startView.delegate = self;
//    self.window.rootViewController = startView;
    
// normal initialisation
    BOOL registered = YES;
    if (registered) {
        EmptyPanelViewController *emptyController = [[EmptyPanelViewController alloc] init];
        
        TsmServerMenuListViewController *serverListController = [[TsmServerMenuListViewController alloc] initWithStyle:UITableViewStyleGrouped];
        [self setMasterNavigationController:[[UINavigationController alloc] initWithRootViewController:serverListController]];
        
        UIViewController *viewController;
        
        // Splitview Handling for iPad
        if (Common.isIPad) {
            [self setDetailNavigationController:[[UINavigationController alloc] initWithRootViewController:emptyController]];
            
            NSArray *viewControllers = [NSArray arrayWithObjects:self.masterNavigationController,
                                        self.detailNavigationController, nil];
            UISplitViewController *splitViewController = [[UISplitViewController alloc] init];
            [splitViewController setViewControllers:viewControllers];
            viewController = splitViewController;
        } else {
            viewController = self.masterNavigationController;
        }
        
        self.window.rootViewController = viewController;
    }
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
