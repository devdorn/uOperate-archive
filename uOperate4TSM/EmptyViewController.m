//
//  EmptyViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "EmptyViewController.h"

@implementation EmptyViewController

- (void)loadView {
    CGRect screenFrame = [[UIScreen mainScreen] applicationFrame];
    UIView *view = [[UIView alloc] initWithFrame:screenFrame];
    [view setBackgroundColor:[UIColor whiteColor]];
    [self setView:view];
    
    [self setTitle:@"Empty!"];
}

#pragma mark - UISplitViewDelegate

- (void)splitViewController:(UISplitViewController *)svc 
     willHideViewController:(UIViewController *)aViewController 
          withBarButtonItem:(UIBarButtonItem *)barButtonItem 
       forPopoverController:(UIPopoverController *)pc {
    // Tabbar don't has a title, so we have to rout to selected viewController
    UIViewController *theViewContoller = aViewController;
    
    if ([aViewController class] == [UITabBarController class]) {
        UITabBarController *tabBar = (UITabBarController *) aViewController;
        theViewContoller = [tabBar selectedViewController];
    }
    [barButtonItem setTitle:[theViewContoller title]];
    [[self navigationItem] setLeftBarButtonItem:barButtonItem];
}

- (void)splitViewController:(UISplitViewController *)svc 
     willShowViewController:(UIViewController *)aViewController 
  invalidatingBarButtonItem:(UIBarButtonItem *)barButtonItem {
    if (barButtonItem == [[self navigationItem] leftBarButtonItem]) {
        [[self navigationItem] setLeftBarButtonItem:nil];
    }
}

@end
