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

#import <RestKit/RestKit.h>

#import "OperationsStore.h"
#import "Server.h"

@implementation AppDelegate

+ (AppDelegate *)sharedAppDelegate {
	return (AppDelegate *) [UIApplication sharedApplication].delegate;
}

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];
    self.window.backgroundColor = [UIColor blackColor];
    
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

    
    StartViewController *startView = [[StartViewController alloc] init];
    startView.delegate = self;
    self.window.rootViewController = startView;

    [self.window makeKeyAndVisible];
    
    // TODO: delete DEBUG code
    // BasUrl: get from Settings"
    NSURL *baseUrl = [NSURL URLWithString:@"http://devdorn:50471/api/"];
//    RKClient *client = [RKClient clientWithBaseURL:baseUrl];
    RKObjectManager *objectManager = [[RKObjectManager alloc] initWithBaseURL:[RKURL URLWithBaseURL:baseUrl]];
//    RKLogConfigureByName("RestKit/Network", RKLogLevelDebug);
//    RKLogConfigureByName("RestKit/ObjectMapping", RKLogLevelDebug);
    XLog(@"Configured objectMapper: %@", objectManager);
    
    [[OperationsStore sharedStore] loadServersWithDelegate:self];
    
    return YES;
}

- (void)didLoadObjects:(NSArray *)objects {
    for (Server *server in objects) {
            XLog(@"server.serverName %@", server.serverName);
            XLog(@"server.status %d", (ServerStatus) server.status);
            for (int i = 0; i < server.roles.count; i++) {
                ServerRole role = (ServerRole) [[server.roles objectAtIndex:i] intValue];
                //            XLog(@"role = %d", role);
                XLog(@"role %@", [Server serverRoleToString:role]);
            }
        }
}

- (void)didFailWithError:(NSError *)error {
    XLog();
}

- (void)reachabilityDidChange:(NSNotification *)notification {
    RKReachabilityObserver* observer = (RKReachabilityObserver *) [notification object];
    RKReachabilityNetworkStatus status = [observer networkStatus];
    if (RKReachabilityNotReachable == status) {
        XLog(@"No network access!");
    } else if (RKReachabilityReachableViaWiFi == status) {
        XLog(@"Online via WiFi!");
    } else if (RKReachabilityReachableViaWWAN == status) {
        XLog(@"Online via Edge or 3G!");
    }
}

- (void)globalTap:(UIGestureRecognizer *)gestureRecognizer {
    [[NSNotificationCenter defaultCenter] postNotificationName:NOTIFICATION_GLOBAL_TAP 
                                                        object:self.window 
                                                      userInfo:[NSDictionary dictionaryWithObject:gestureRecognizer 
                                                                                           forKey:kGlobalGestureRecognizer]];
}

#pragma mark - StartViewControllerDelegate
- (void)startViewControllerDidFinishStartSequence:(StartViewController *)startViewController {
    if (!self.savedRootViewController) {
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
    if (YES) {
        StartViewController *startView = [[StartViewController alloc] init];
        startView.delegate = self;
        self.window.rootViewController = startView;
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
