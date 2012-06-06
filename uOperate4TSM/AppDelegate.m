//
//  AppDelegate.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "AppDelegate.h"
#import "OperationsPanelListViewController.h"
#import "MessagePanelViewController.h"
#import "StatusPanelViewController.h"
#import "SettingsListViewController.h"

#import "EmptyViewController.h"
#import "UIView+FindAndResignFirstResponder.h"
#import "SortView.h"

@implementation AppDelegate

@synthesize window = _window;
@synthesize tabBarController = _tabBarController;

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];

    // Dummy for tests
    EmptyViewController *emptyController = [[EmptyViewController alloc] init];
    
    // Tabbar Menu Items / Panels
    OperationsPanelListViewController *operationPanelListController = [[OperationsPanelListViewController alloc] init];
    UINavigationController *operationPanelNavController = [[UINavigationController alloc] initWithRootViewController:operationPanelListController];
    [[operationPanelNavController tabBarItem] setTitle:@"Operational Panel"];
    
    MessagePanelViewController *messagePanelController = [[MessagePanelViewController alloc] init];
    UINavigationController *messagePanelNavController = [[UINavigationController alloc] initWithRootViewController:messagePanelController];
    [[messagePanelNavController tabBarItem] setTitle:@"Message Panel"];
    
    StatusPanelViewController *statusPanelController = [[StatusPanelViewController alloc] init];
    UINavigationController *statusPanelNavController = [[UINavigationController alloc] initWithRootViewController:statusPanelController];
    [[statusPanelNavController tabBarItem] setTitle:@"Status Panel"];
    
//    SettingsListViewController *settingsListController = [[SettingsListViewController alloc] init];
//    UINavigationController *settingsNavController = [[UINavigationController alloc] initWithRootViewController:settingsListController];
//    [[settingsNavController tabBarItem] setTitle:@"Settings"];
    
    // TabbarController
    [self setTabBarController:[[UITabBarController alloc] init]];
    [[self tabBarController] setDelegate:self];
    [[self tabBarController] setViewControllers:[NSArray arrayWithObjects:operationPanelNavController, messagePanelNavController, statusPanelNavController, nil]];

    // Splitview Handling for iPad
    if (Common.isIPad) {
        UINavigationController *detailController = [[UINavigationController alloc] initWithRootViewController:emptyController];
        NSArray *viewControllers = [NSArray arrayWithObjects:[self tabBarController], detailController, nil];
        
        UISplitViewController *splitViewController = [[UISplitViewController alloc] init];
        [splitViewController setDelegate:emptyController];
        [splitViewController setViewControllers:viewControllers];
        [[self window] setRootViewController:splitViewController];   
        [application setStatusBarOrientation:UIInterfaceOrientationLandscapeLeft animated:NO];
    }else {
        [[self window] setRootViewController:[self tabBarController]];   
        // we need to know, when to hide the Tabbar for iPhone
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(showTabbarNotification:) 
                                                     name:NOTIFICATION_SHOW_BASE_TABBAR
                                                   object:nil];
    }
    
    // We need to know if an Operations View is opened, so we could disable Editbehavior in Server List
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(operationsViewLoadedNotification:) 
                                                 name:NOTIFICATION_OP_VIEW_LOADED
                                               object:nil];

    // We need to know, if someone is tapping out
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] 
                                   initWithTarget:self 
                                   action:@selector(globalTap:)];
    tap.cancelsTouchesInView = NO; // So that legit taps on the table bubble up to the tableview
    [self.window addGestureRecognizer:tap];
    
    self.window.backgroundColor = [UIColor whiteColor];
    [self.window makeKeyAndVisible];
    return YES;
}

-(void)globalTap:(UIGestureRecognizer *)gestureRecognizer {
//    XLog(@"%@", NSStringFromSelector(_cmd));
    [[NSNotificationCenter defaultCenter] postNotificationName:NOTIFICATION_GLOBAL_TAB 
                                                        object:self.window 
                                                      userInfo:[NSDictionary dictionaryWithObject:gestureRecognizer 
                                                                                           forKey:kGlobalGestureRecognizer]];
}

- (void)operationsViewLoadedNotification:(NSNotification *)notification {
    XLog (@"Successfully received the operations notification : %@", [notification object]);
}

- (void)showTabbarNotification:(NSNotification *)notification{
    BOOL showTabBar = [[[notification userInfo] objectForKey:kShowTabbar] boolValue];
    if (showTabBar) {
        [self showTabBar:[self tabBarController]];            
    } else {
        [self hideTabBar:[self tabBarController]];            
    }
}

-(void)tabBarController:(UITabBarController *)tabBarController didSelectViewController:(UIViewController *)viewController {
  //  XLog(@"Selected ViewController %@", [viewController title]);
}

- (void)hideTabBar:(UITabBarController *) tabbarcontroller {
//    XLog(@"%@", NSStringFromSelector(_cmd));  
    [UIView beginAnimations:nil context:NULL];
    [UIView setAnimationDuration:0.3];
    for(UIView *view in tabbarcontroller.view.subviews)
    {
        if([view isKindOfClass:[UITabBar class]])
        {
            [view setFrame:CGRectMake(view.frame.origin.x, 480, view.frame.size.width, view.frame.size.height)];
        } 
        else 
        {
            [view setFrame:CGRectMake(view.frame.origin.x, view.frame.origin.y, view.frame.size.width, 480)];
        }
        
    }
  
    [UIView commitAnimations];
}

- (void)showTabBar:(UITabBarController *) tabbarcontroller {
     XLog(@"%@", NSStringFromSelector(_cmd));  
    [UIView beginAnimations:nil context:NULL];
    [UIView setAnimationDuration:0.3];
    for(UIView *view in tabbarcontroller.view.subviews)
    {
        if([view isKindOfClass:[UITabBar class]])
        {
            [view setFrame:CGRectMake(view.frame.origin.x, 431, view.frame.size.width, view.frame.size.height)];
        } 
        else 
        {
            [view setFrame:CGRectMake(view.frame.origin.x, view.frame.origin.y, view.frame.size.width, 431)];
        }
     }
    
    [UIView commitAnimations]; 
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
