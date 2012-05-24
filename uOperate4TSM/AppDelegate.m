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
#import "SettingsListViewController.h"
#import "BaseOperationsUITableViewController.h"

@implementation AppDelegate

@synthesize window = _window;
@synthesize tabBarController = _tabBarController;

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];

    // Tabbar Menu Items
    ServerListViewController *serverListController = [[ServerListViewController alloc] init];
    UINavigationController *serverNavController = [[UINavigationController alloc] initWithRootViewController:serverListController];
    [[serverNavController tabBarItem] setTitle:@"Operational Panel"];
    
    SettingsListViewController *settingsListController = [[SettingsListViewController alloc] init];
    UINavigationController *settingsNavController = [[UINavigationController alloc] initWithRootViewController:settingsListController];
    UITabBarItem *settingsTabbarItem = [[UITabBarItem alloc] initWithTabBarSystemItem:UITabBarSystemItemFeatured tag:100];
    [settingsListController setTabBarItem:settingsTabbarItem];
    
    // TabbarController
    [self setTabBarController:[[UITabBarController alloc] init]];
    [[self tabBarController] setDelegate:self];
    [[self tabBarController] setViewControllers:[NSArray arrayWithObjects:serverNavController, settingsNavController, nil]];

    EmptyViewController *emptyController = [[EmptyViewController alloc] init];

    // Splitview Handling for iPad
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        UINavigationController *detailController = [[UINavigationController alloc] initWithRootViewController:emptyController];
        
        NSArray *viewControllers = [NSArray arrayWithObjects:[self tabBarController], detailController, nil];
        
        UISplitViewController *splitViewController = [[UISplitViewController alloc] init];
        [splitViewController setDelegate:emptyController];
        [splitViewController setViewControllers:viewControllers];
        [[self window] setRootViewController:splitViewController];   
        [application setStatusBarOrientation:UIInterfaceOrientationLandscapeLeft animated:NO];
    }else {
        [[self window] setRootViewController:[self tabBarController]];   
    }
    
    // We need to know if an Operations View is opened, so we could disable Editbehavior in Server List
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(operationsViewLoadedNotification:) 
                                                 name:@"OperationsViewLoaded"
                                               object:nil];

    
    self.window.backgroundColor = [UIColor whiteColor];
    [self.window makeKeyAndVisible];
    return YES;
}

- (void)operationsViewLoadedNotification:(NSNotification *)notification
{
    NSLog (@"Successfully received the operations notification : %@", [notification object]);
        if (![[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
            if([[notification object] superclass] == [BaseOperationsUITableViewController class]){
                [self hideTabBar:[self tabBarController]];
            }else {
                [self showTabBar:[self tabBarController]];
            }
        }
}


-(void)tabBarController:(UITabBarController *)tabBarController didSelectViewController:(UIViewController *)viewController {
    NSLog(@"Selected ViewController %@", [viewController title]);
}


- (void) hideTabBar:(UITabBarController *) tabbarcontroller {
    NSLog(@"%@", NSStringFromSelector(_cmd));  
    [UIView beginAnimations:nil context:NULL];
    [UIView setAnimationDuration:0.5];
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

- (void) showTabBar:(UITabBarController *) tabbarcontroller {
     NSLog(@"%@", NSStringFromSelector(_cmd));  
    [UIView beginAnimations:nil context:NULL];
    [UIView setAnimationDuration:0.5];
    for(UIView *view in tabbarcontroller.view.subviews)
    {
        //NSLog(@"%@", view);
        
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


- (void)applicationWillResignActive:(UIApplication *)application
{
    // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
    // Use this method to pause ongoing tasks, disable timers, and throttle down OpenGL ES frame rates. Games should use this method to pause the game.
}

- (void)applicationDidEnterBackground:(UIApplication *)application
{
    // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later. 
    // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
}

- (void)applicationWillEnterForeground:(UIApplication *)application
{
    // Called as part of the transition from the background to the inactive state; here you can undo many of the changes made on entering the background.
}

- (void)applicationDidBecomeActive:(UIApplication *)application
{
    // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
}

- (void)applicationWillTerminate:(UIApplication *)application
{
    // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
}

- (void) dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


@end
